import 'package:flutter/material.dart';

import 'auth_api.dart';
import 'theme.dart';

class AccessPage extends StatefulWidget {
  const AccessPage({
    super.key,
    required this.brand,
    required this.api,
    required this.onAuthenticated,
  });
  final Widget brand;
  final AuthApi api;
  final ValueChanged<Map<String, dynamic>> onAuthenticated;

  @override
  State<AccessPage> createState() => _AccessPageState();
}

class _AccessPageState extends State<AccessPage> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  bool register = false;
  bool hidden = true;
  bool busy = false;
  String? error;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void changeMode() {
    FocusScope.of(context).unfocus();
    setState(() {
      register = !register;
      hidden = true;
      error = null;
      password.clear();
    });
  }

  Future<void> submit() async {
    if (busy || !form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      error = null;
    });
    try {
      if (register) {
        await widget.api.register(email.text, password.text);
      } else {
        await widget.api.login(email.text, password.text);
      }
      final identity = await widget.api.me();
      if (mounted) widget.onAuthenticated(identity);
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.large),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(alignment: Alignment.centerLeft, child: widget.brand),
                    const SizedBox(height: Spacing.section),
                    Text(
                      register ? 'Crea tu cuenta' : 'Inicia sesión',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: Spacing.small),
                    Text(
                      register
                          ? 'Encuentra comunidades que compartan tus intereses.'
                          : 'Vuelve a tus comunidades y conversaciones.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: Spacing.large),
                    TextFormField(
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      autofillHints: const [AutofillHints.email],
                      decoration: const InputDecoration(
                        labelText: 'Correo electrónico',
                        prefixIcon: Icon(Icons.alternate_email),
                      ),
                      validator: (value) =>
                          RegExp(
                            r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                          ).hasMatch(value?.trim() ?? '')
                          ? null
                          : 'Introduce un correo válido',
                    ),
                    const SizedBox(height: Spacing.medium),
                    TextFormField(
                      controller: password,
                      obscureText: hidden,
                      autocorrect: false,
                      enableSuggestions: false,
                      autofillHints: [
                        register
                            ? AutofillHints.newPassword
                            : AutofillHints.password,
                      ],
                      keyboardType: TextInputType.visiblePassword,
                      onFieldSubmitted: (_) => submit(),
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          tooltip: hidden
                              ? 'Mostrar contraseña'
                              : 'Ocultar contraseña',
                          onPressed: busy
                              ? null
                              : () => setState(() => hidden = !hidden),
                          icon: Icon(
                            hidden
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if ((value ?? '').isEmpty) {
                          return 'Introduce tu contraseña';
                        }
                        if (register && value!.length < 12) {
                          return 'Usa al menos 12 caracteres';
                        }
                        return null;
                      },
                    ),
                    if (error != null) ...[
                      const SizedBox(height: Spacing.medium),
                      Text(
                        error!,
                        style: TextStyle(color: colors.error),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: Spacing.large),
                    FilledButton(
                      onPressed: busy ? null : submit,
                      child: busy
                          ? const SizedBox.square(
                              dimension: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(register ? 'Crear cuenta' : 'Entrar'),
                    ),
                    const SizedBox(height: Spacing.small),
                    TextButton(
                      onPressed: busy ? null : changeMode,
                      child: Text(
                        register ? 'Ya tengo cuenta' : 'Crear una cuenta',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
