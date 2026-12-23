import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'access.dart';
import 'auth_api.dart';
import 'community_page.dart';
import 'theme.dart';

void main() => runApp(const AminoApp());

class AminoApp extends StatefulWidget {
  const AminoApp({super.key});
  @override
  State<AminoApp> createState() => _AminoAppState();
}

class _AminoAppState extends State<AminoApp> {
  final api = AuthApi(const FlutterSecureStorage());
  final navigatorKey = GlobalKey<NavigatorState>();
  Map<String, dynamic>? identity;
  bool loading = true;
  late final AppLinks appLinks;
  StreamSubscription<Uri>? inviteSubscription;
  String? pendingInviteToken;
  bool openingInvite = false;

  @override
  void initState() {
    super.initState();
    appLinks = AppLinks();
    inviteSubscription = appLinks.uriLinkStream.listen(
      handleIncomingLink,
      onError: (_) {},
    );
    appLinks
        .getInitialLink()
        .then((uri) {
          if (uri != null) handleIncomingLink(uri);
        })
        .catchError((_) {});
    restore();
  }

  @override
  void dispose() {
    inviteSubscription?.cancel();
    super.dispose();
  }

  void handleIncomingLink(Uri uri) {
    if (uri.scheme != 'amino' ||
        uri.host != 'invite' ||
        uri.pathSegments.length != 1) {
      return;
    }
    final token = uri.pathSegments.single;
    if (!RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(token)) return;
    pendingInviteToken = token;
    openPendingInvite();
  }

  void openPendingInvite() {
    if (identity == null || pendingInviteToken == null || openingInvite) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final navigator = navigatorKey.currentState;
      final token = pendingInviteToken;
      if (navigator == null ||
          token == null ||
          identity == null ||
          openingInvite) {
        return;
      }
      openingInvite = true;
      navigator
          .push(
            MaterialPageRoute<void>(
              builder: (_) => InviteAcceptancePage(api: api, token: token),
            ),
          )
          .whenComplete(() {
            openingInvite = false;
            if (pendingInviteToken == token) pendingInviteToken = null;
          });
    });
  }

  Future<void> restore() async {
    Map<String, dynamic>? restoredIdentity;
    try {
      restoredIdentity = await api.me();
    } on AuthSessionExpired {
      try {
        await api.clearLocalSession();
      } on Object {
        // A storage failure must not hold the launch screen indefinitely.
      }
    } on AuthException {
      // Show the access screen when Amino is unreachable or no session exists.
    } on Object catch (error, stackTrace) {
      debugPrint('Amino session restore failed: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) {
        setState(() {
          identity = restoredIdentity;
          loading = false;
        });
      }
    }
    if (restoredIdentity != null) openPendingInvite();
  }

  void onAuthenticated(Map<String, dynamic> value) {
    setState(() => identity = value);
    openPendingInvite();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    navigatorKey: navigatorKey,
    title: 'Amino',
    debugShowCheckedModeBanner: false,
    theme: aminoTheme(Brightness.light),
    darkTheme: aminoTheme(Brightness.dark),
    home: loading
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : identity == null
        ? AccessPage(
            brand: const Brand(),
            api: api,
            onAuthenticated: onAuthenticated,
          )
        : HomePage(
            identity: identity!,
            api: api,
            logout: () async {
              await api.logout();
              if (mounted) setState(() => identity = null);
            },
          ),
  );
}

class Brand extends StatelessWidget {
  const Brand({super.key});
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(
        Icons.bubble_chart_rounded,
        size: 44,
        color: Theme.of(context).colorScheme.primary,
      ),
      const SizedBox(width: Spacing.small),
      Text('Amino', style: Theme.of(context).textTheme.headlineLarge),
    ],
  );
}
