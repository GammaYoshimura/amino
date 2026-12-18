import 'package:flutter/material.dart';

import 'theme.dart';

class AccessPage extends StatefulWidget {
  const AccessPage({super.key, required this.brand});
  final Widget brand;

  @override
  State<AccessPage> createState() => _AccessPageState();
}

class _AccessPageState extends State<AccessPage> {
  final form = GlobalKey<FormState>();
  bool register = false;
  bool hidden = true;

  void changeMode() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    form.currentState!.reset();
    setState(() {
      register = !register;
      hidden = true;
    });
  }

  void checkFields() {
    if (!form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Vista previa. El acceso todavía no está conectado.'),
        ),
      );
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
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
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
                      obscureText: hidden,
                      autocorrect: false,
                      enableSuggestions: false,
                      keyboardType: TextInputType.visiblePassword,
                      onFieldSubmitted: (_) => checkFields(),
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          tooltip: hidden
                              ? 'Mostrar contraseña'
                              : 'Ocultar contraseña',
                          onPressed: () => setState(() => hidden = !hidden),
                          icon: Icon(
                            hidden
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator: (value) => (value ?? '').isEmpty
                          ? 'Introduce tu contraseña'
                          : null,
                    ),
                    const SizedBox(height: Spacing.large),
                    FilledButton(
                      onPressed: checkFields,
                      child: Text(register ? 'Crear cuenta' : 'Entrar'),
                    ),
                    const SizedBox(height: Spacing.small),
                    TextButton(
                      onPressed: changeMode,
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
