import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'access.dart';
import 'auth_api.dart';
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
    } on AuthException {
      await api.logout();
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

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.identity, required this.logout});
  final Map<String, dynamic> identity;
  final VoidCallback logout;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Brand(),
      actions: [
        IconButton(
          onPressed: logout,
          tooltip: 'Cerrar sesión',
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.large),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_outline, size: 56),
            const SizedBox(height: Spacing.medium),
            Text(
              'Ya estás dentro',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Spacing.small),
            Text(
              identity['Email'] as String? ?? '',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Spacing.large),
            const Text(
              'Tu cuenta está lista. Estamos preparando las comunidades.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
