import 'package:amino/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('Botón legible en modo ${brightness.name}', (tester) async {
      final theme = aminoTheme(brightness);
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(Spacing.large),
              child: FilledButton(
                onPressed: () {},
                child: const Text('Entrar'),
              ),
            ),
          ),
        ),
      );
      final colors = Theme.of(tester.element(find.text('Entrar'))).colorScheme;
      final a = colors.primary.computeLuminance();
      final b = colors.onPrimary.computeLuminance();
      final contrast = a > b ? (a + .05) / (b + .05) : (b + .05) / (a + .05);
      expect(contrast, greaterThanOrEqualTo(4.5));
      expect(colors.brightness, brightness);
    });
  }
}
