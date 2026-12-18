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
  Map<String, dynamic>? identity;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    restore();
  }

  Future<void> restore() async {
    try {
      final result = await api.me();
      if (mounted) {
        setState(() {
          identity = result;
          loading = false;
        });
      }
    } on AuthSessionExpired {
      await api.logout();
      if (mounted) {
        setState(() {
          identity = null;
          loading = false;
        });
      }
    } on AuthException {
      if (mounted) {
        setState(() {
          identity = null;
          loading = false;
        });
      }
    }
  }

  void onAuthenticated(Map<String, dynamic> value) =>
      setState(() => identity = value);

  @override
  Widget build(BuildContext context) => MaterialApp(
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
