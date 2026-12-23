import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApi {
  AuthApi(this.storage);
  final FlutterSecureStorage storage;
  static final Uri base = Uri.https('amino.albertosolar.me', '');
  static const _cookieKey = 'amino.session.cookie';

  Future<dynamic> _send(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final request = await client
          .openUrl(method, base.resolve(path))
          .timeout(const Duration(seconds: 10));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(
        'X-Client-Platform',
        Platform.isAndroid
            ? 'Android'
            : Platform.isIOS
            ? 'iOS'
            : 'Desktop',
      );
      headers?.forEach(request.headers.set);
      final cookie = await storage
          .read(key: _cookieKey)
          .timeout(const Duration(seconds: 5));
      if (cookie != null && cookie.isNotEmpty) {
        request.headers.set(HttpHeaders.cookieHeader, cookie);
      }
      if (body != null) {
        request.headers.contentType = ContentType.json;
        request.write(jsonEncode(body));
      }
      final response = await request.close().timeout(
        const Duration(seconds: 12),
      );
      final setCookie = response.headers[HttpHeaders.setCookieHeader];
      if (setCookie != null) {
        final value = _extractCookie(setCookie);
        if (value == null) {
          await storage
              .delete(key: _cookieKey)
              .timeout(const Duration(seconds: 5));
        } else {
          await storage
              .write(key: _cookieKey, value: value)
              .timeout(const Duration(seconds: 5));
        }
      }
      final text = await utf8.decoder
          .bind(response)
          .join()
          .timeout(const Duration(seconds: 12));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        if (path == '/auth/me' && response.statusCode == 401) {
          throw const AuthSessionExpired();
        }
        throw AuthException(switch (response.statusCode) {
          400 => 'Revisa el correo y la contraseña.',
          409 =>
            path.startsWith('/v1/posts/') && method == 'PATCH'
                ? 'La publicación cambió o la clave de edición ya se usó.'
                : path == '/v1/borrar'
                ? 'La clave de eliminación ya se usó con otra publicación.'
                : path == '/auth/register'
                ? 'Ya existe una cuenta con ese correo.'
                : path.endsWith('/comments')
                ? 'La clave del comentario ya se usó con otro contenido.'
                : path.contains('/posts')
                ? 'La clave de publicación ya se usó con otro contenido.'
                : path == '/v1/chats'
                ? 'La clave de sala ya se usó con otro contenido.'
                : 'Ya existe una comunidad con esa dirección.',
          429 => 'Demasiados intentos. Espera un minuto.',
          401 => 'Correo o contraseña incorrectos.',
          _ => 'No se pudo conectar. Inténtalo de nuevo.',
        });
      }
      if (text.isEmpty) return {};
      final value = jsonDecode(text);
      if (value is Map<String, dynamic> || value is List<dynamic>) return value;
      throw const AuthException('Respuesta inválida del servidor.');
    } on TimeoutException {
      throw const AuthException('Amino ha tardado demasiado en responder.');
    } on SocketException {
      throw const AuthException('No hay conexión con Amino.');
    } on HttpException {
      throw const AuthException('No hay conexión segura con Amino.');
    } on FormatException {
      throw const AuthException('Respuesta inválida del servidor.');
    } on HandshakeException {
      throw const AuthException('No se pudo verificar la conexión segura.');
    } finally {
      client.close(force: true);
    }
  }

  String? _extractCookie(List<String> cookies) {
    for (final header in cookies) {
      final pair = header.split(';').first.trim();
      if (pair.startsWith('__Host-amino=') &&
          pair.length > '__Host-amino='.length) {
        return pair;
      }
      if (pair.startsWith('__Host-amino=')) {
        return null;
      }
    }
    return null;
  }

  Future<void> register(String email, String password) async => _send(
    '/auth/register',
    method: 'POST',
    body: {'email': email.trim(), 'password': password},
  );

  Future<void> login(String email, String password) async => _send(
    '/auth/login',
    method: 'POST',
    body: {'email': email.trim(), 'password': password},
  );

  Future<Map<String, dynamic>> me() async =>
      (await _send('/auth/me')) as Map<String, dynamic>;

  Future<Map<String, dynamic>> updateDisplayName(String displayName) async =>
      (await _send(
            '/auth/profile',
            method: 'PATCH',
            body: {'display_name': displayName},
          ))
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> setCommunityAlias(
    String communityId,
    String alias,
  ) async =>
      (await _send(
            '/v1/alias',
            method: 'POST',
            body: {'community_id': communityId, 'alias': alias},
          ))
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> setCommunityBio(
    String communityId,
    String bio,
    String language,
  ) async =>
      (await _send(
            '/v1/bio',
            method: 'POST',
            body: {
              'community_id': communityId,
              'bio': bio,
              'language': language,
            },
          ))
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> communityProfile(
    String communityId,
    String accountId,
  ) async =>
      (await _send(
            '/v1/profile?community_id=${Uri.encodeQueryComponent(communityId)}&account_id=${Uri.encodeQueryComponent(accountId)}',
          ))
          as Map<String, dynamic>;

  Future<List<dynamic>> communityMembers(
    String communityId, {
    String query = '',
  }) async =>
      (await _send(
            '/v1/miembros?community_id=${Uri.encodeQueryComponent(communityId)}&q=${Uri.encodeQueryComponent(query)}',
          ))
          as List<dynamic>;

  Future<List<dynamic>> communityModerationEvents(String communityId) async =>
      (await _send('/v1/communities/$communityId/moderation')) as List<dynamic>;

  Future<Map<String, dynamic>> submitCommunityFeedback(
    String communityId,
    String category,
    String body,
  ) async =>
      (await _send(
            '/v1/communities/$communityId/feedback',
            method: 'POST',
            body: {'category': category, 'body': body},
          ))
          as Map<String, dynamic>;

  Future<List<dynamic>> communityFeedback(
    String communityId, {
    String status = '',
    String category = '',
  }) async {
    final query = <String, String>{
      if (status.isNotEmpty) 'status': status,
      if (category.isNotEmpty) 'category': category,
    };
    final uri = Uri(
      path: '/v1/communities/$communityId/feedback',
      queryParameters: query.isEmpty ? null : query,
    );
    return (await _send(uri.toString())) as List<dynamic>;
  }

  Future<Map<String, dynamic>> communityFeedbackCounts(
    String communityId,
  ) async =>
      (await _send('/v1/communities/$communityId/feedback/counts'))
          as Map<String, dynamic>;

  Future<List<dynamic>> myCommunityFeedback(String communityId) async =>
      (await _send('/v1/communities/$communityId/feedback/mine'))
          as List<dynamic>;

  Future<void> updateCommunityFeedbackStatus(
    String communityId,
    String feedbackId,
    String status,
  ) async => _send(
    '/v1/communities/$communityId/feedback/$feedbackId',
    method: 'PATCH',
    body: {'status': status},
  );

  Future<List<dynamic>> sessions() async =>
      (await _send('/v1/sessions')) as List<dynamic>;

  Future<void> revokeSession(String sessionId) async =>
      _send('/v1/sessions', method: 'POST', body: {'session_id': sessionId});

  Future<List<dynamic>> communities() async =>
      (await _send('/v1/communities')) as List<dynamic>;

  Future<List<dynamic>> recentPosts() async =>
      (await _send('/v1/recent')) as List<dynamic>;

  Future<List<dynamic>> discover(
    String query, {
    String sort = 'recent',
  }) async =>
      (await _send(
            '/v1/discover?q=${Uri.encodeQueryComponent(query)}&sort=${Uri.encodeQueryComponent(sort)}',
          ))
          as List<dynamic>;

  Future<Map<String, dynamic>> createCommunity(
    String name,
    String slug, {
    String visibility = 'public',
    String? idempotencyKey,
  }) async =>
      (await _send(
            '/v1/communities',
            method: 'POST',
            body: {'name': name, 'slug': slug, 'visibility': visibility},
            headers: {'Idempotency-Key': idempotencyKey ?? newIdempotencyKey()},
          ))
          as Map<String, dynamic>;

  String newIdempotencyKey() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final value = bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return '${value.substring(0, 8)}-${value.substring(8, 12)}-${value.substring(12, 16)}-${value.substring(16, 20)}-${value.substring(20)}';
  }

  Future<Map<String, dynamic>> joinCommunity(String id) async =>
      (await _send('/v1/communities/$id/join', method: 'POST'))
          as Map<String, dynamic>;

  Future<void> leaveCommunity(String id) async =>
      _send('/v1/salir', method: 'POST', body: {'community_id': id});

  Future<void> appointCommunityLeader(
    String communityId,
    String accountId,
  ) async => _send(
    '/v1/communities/$communityId/leaders',
    method: 'POST',
    body: {'account_id': accountId},
  );

  Future<void> removeCommunityMember(
    String communityId,
    String accountId,
  ) async => _send(
    '/v1/communities/$communityId/members/$accountId',
    method: 'DELETE',
  );

  Future<void> transferCommunityOwner(
    String communityId,
    String accountId,
  ) async =>
      _send('/v1/communities/$communityId/owner/$accountId', method: 'PUT');

  Future<void> revokeCommunityLeader(
    String communityId,
    String accountId,
  ) async => _send(
    '/v1/communities/$communityId/leaders/$accountId',
    method: 'DELETE',
  );

  Future<List<dynamic>> communityInvites(String communityId) async =>
      (await _send('/v1/communities/$communityId/invites')) as List<dynamic>;

  Future<Map<String, dynamic>> createCommunityInvite(
    String communityId, {
    int maxUses = 50,
    int expiresInDays = 30,
  }) async =>
      (await _send(
            '/v1/communities/$communityId/invites',
            method: 'POST',
            body: {'max_uses': maxUses, 'expires_in_days': expiresInDays},
          ))
          as Map<String, dynamic>;

  Future<void> revokeCommunityInvite(
    String communityId,
    String inviteId,
  ) async => _send(
    '/v1/communities/$communityId/invites/$inviteId/revoke',
    method: 'POST',
  );

  Future<Map<String, dynamic>> previewCommunityInvite(String token) async =>
      (await _send('/v1/invites/$token')) as Map<String, dynamic>;

  Future<Map<String, dynamic>> acceptCommunityInvite(String token) async =>
      (await _send('/v1/invites/$token/accept', method: 'POST'))
          as Map<String, dynamic>;

  Future<void> updateCommunitySettings(
    String id, {
    required String description,
    required String rules,
    required String accentColor,
  }) async => _send(
    '/v1/communities/$id/settings',
    method: 'PATCH',
    body: {
      'description': description,
      'rules': rules,
      'accent_color': accentColor,
    },
  );

  Future<List<dynamic>> feed(String id, {String category = ''}) async {
    final query = category.isEmpty
        ? ''
        : '?category=${Uri.encodeQueryComponent(category)}';
    return (await _send('/v1/communities/$id/posts$query')) as List<dynamic>;
  }

  Future<Map<String, dynamic>> publish(
    String id,
    String title,
    String body, {
    String? idempotencyKey,
  }) async =>
      (await _send(
            '/v1/communities/$id/posts',
            method: 'POST',
            body: {'title': title, 'body': body},
            headers: {'Idempotency-Key': idempotencyKey ?? newIdempotencyKey()},
          ))
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> editPost(
    String postId,
    String title,
    String body,
    int version, {
    required String idempotencyKey,
  }) async =>
      (await _send(
            '/v1/posts/$postId',
            method: 'PATCH',
            body: {'title': title, 'body': body, 'version': version},
            headers: {'Idempotency-Key': idempotencyKey},
          ))
          as Map<String, dynamic>;

  Future<void> deletePost(
    String postId, {
    required String idempotencyKey,
  }) async => _send(
    '/v1/borrar',
    method: 'POST',
    body: {'post_id': postId},
    headers: {'Idempotency-Key': idempotencyKey},
  );

  Future<void> classifyPost(String postId, String category) async => _send(
    '/v1/clasificar',
    method: 'POST',
    body: {'post_id': postId, 'category': category},
  );

  Future<void> likePost(String postId) async =>
      _send('/v1/likes', method: 'POST', body: {'post_id': postId});

  Future<void> unlikePost(String postId) async =>
      _send('/v1/unlike', method: 'POST', body: {'post_id': postId});

  Future<List<dynamic>> comments(String postId) async =>
      (await _send('/v1/posts/$postId/comments')) as List<dynamic>;

  Future<Map<String, dynamic>> comment(
    String postId,
    String body, {
    String? idempotencyKey,
  }) async =>
      (await _send(
            '/v1/posts/$postId/comments',
            method: 'POST',
            body: {'body': body},
            headers: {'Idempotency-Key': idempotencyKey ?? newIdempotencyKey()},
          ))
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> replyComment(
    String postId,
    String parentCommentId,
    String body, {
    String? idempotencyKey,
  }) async =>
      (await _send(
            '/v1/responder',
            method: 'POST',
            body: {
              'post_id': postId,
              'parent_comment_id': parentCommentId,
              'body': body,
            },
            headers: {'Idempotency-Key': idempotencyKey ?? newIdempotencyKey()},
          ))
          as Map<String, dynamic>;

  Future<void> deleteComment(String commentId) async =>
      _send('/v1/retirar', method: 'POST', body: {'comment_id': commentId});

  Future<Map<String, dynamic>> dailyStatus() async =>
      (await _send('/v1/checkin')) as Map<String, dynamic>;

  Future<Map<String, dynamic>> claimDailyVisit() async =>
      (await _send('/v1/checkin', method: 'POST')) as Map<String, dynamic>;

  Future<List<dynamic>> chats(String communityId) async =>
      (await _send(
            '/v1/chats?community_id=${Uri.encodeQueryComponent(communityId)}',
          ))
          as List<dynamic>;

  Future<List<dynamic>> joinedChats() async =>
      (await _send('/v1/unidas')) as List<dynamic>;

  Future<Map<String, dynamic>> createChat(
    String communityId,
    String name, {
    String? idempotencyKey,
  }) async =>
      (await _send(
            '/v1/chats',
            method: 'POST',
            body: {'community_id': communityId, 'name': name},
            headers: {'Idempotency-Key': idempotencyKey ?? newIdempotencyKey()},
          ))
          as Map<String, dynamic>;

  Future<void> joinChat(String chatId) async =>
      _send('/v1/chats/$chatId/join', method: 'POST');

  Future<void> leaveChat(String chatId) async =>
      _send('/v1/salir-sala', method: 'POST', body: {'chat_id': chatId});

  Future<int> markChatRead(String chatId, int lastReadId) async {
    final result =
        await _send(
              '/v1/lectura',
              method: 'POST',
              body: {'chat_id': chatId, 'last_read_id': lastReadId},
            )
            as Map<String, dynamic>;
    return int.tryParse(result['last_read_id']?.toString() ?? '') ?? lastReadId;
  }

  Future<List<dynamic>> chatMessages(String chatId, {int? after}) async =>
      (await _send(
            '/v1/chats/$chatId/messages${after == null ? '' : '?after=$after'}',
          ))
          as List<dynamic>;

  Future<WebSocket> connectChat(String chatId) async {
    final cookie = await storage.read(key: _cookieKey);
    if (cookie == null || cookie.isEmpty) throw const AuthSessionExpired();
    final uri = Uri.https(base.host, '/ws', {
      'chat_id': chatId,
    }).replace(scheme: 'wss');
    return WebSocket.connect(
      uri.toString(),
      headers: {HttpHeaders.cookieHeader: cookie},
    ).timeout(const Duration(seconds: 10));
  }

  void sendChatMessage(WebSocket socket, String body, String nonce) {
    if (socket.readyState != WebSocket.open) {
      throw const AuthException('El chat está reconectando.');
    }
    socket.add(jsonEncode({'body': body, 'nonce': nonce}));
  }

  Future<void> logout() async {
    try {
      await _send('/auth/logout', method: 'POST');
    } finally {
      await clearLocalSession();
    }
  }

  Future<void> clearLocalSession() async {
    await storage.delete(key: _cookieKey).timeout(const Duration(seconds: 5));
  }
}

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
  @override
  String toString() => message;
}

class AuthSessionExpired extends AuthException {
  const AuthSessionExpired() : super('La sesión ha caducado.');
}
