import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApi {
  AuthApi(this.storage);
  final FlutterSecureStorage storage;
  static final Uri base = Uri.https('amino.albertosolar.me', '');
  static const _cookieKey = 'amino.session.cookie';

  Future<Map<String, dynamic>> _send(
    String path, {
    String method = 'GET',
    Map<String, String>? body,
  }) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final request = await client
          .openUrl(method, base.resolve(path))
          .timeout(const Duration(seconds: 10));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final cookie = await storage.read(key: _cookieKey);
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
          await storage.delete(key: _cookieKey);
        } else {
          await storage.write(key: _cookieKey, value: value);
        }
      }
      final text = await utf8.decoder.bind(response).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthException(switch (response.statusCode) {
          400 => 'Revisa el correo y la contraseña.',
          409 => 'Ya existe una cuenta con ese correo.',
          429 => 'Demasiados intentos. Espera un minuto.',
          401 => 'Correo o contraseña incorrectos.',
          _ => 'No se pudo conectar. Inténtalo de nuevo.',
        });
      }
      if (text.isEmpty) return {};
      final value = jsonDecode(text);
      if (value is Map<String, dynamic>) return value;
      throw const AuthException('Respuesta inválida del servidor.');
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

  Future<Map<String, dynamic>> me() => _send('/auth/me');

  Future<void> logout() async {
    try {
      await _send('/auth/logout', method: 'POST');
    } finally {
      await storage.delete(key: _cookieKey);
    }
  }
}

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
  @override
  String toString() => message;
}
