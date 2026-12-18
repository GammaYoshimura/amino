import 'package:amino/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Valida localmente sin enviar credenciales', (tester) async {
    await tester.pumpWidget(const AminoApp());
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();
    expect(find.text('Introduce un correo válido'), findsOneWidget);
    expect(find.text('Introduce tu contraseña'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, 'persona@example.org');
    await tester.enterText(fields.last, 'ejemplo de prueba');
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Vista previa'), findsOneWidget);
  });

  testWidgets('Cambiar a registro limpia y oculta la contraseña', (
    tester,
  ) async {
    await tester.pumpWidget(const AminoApp());
    EditableText password() =>
        tester.widget<EditableText>(find.byType(EditableText).last);
    expect(password().obscureText, isTrue);
    await tester.enterText(find.byType(TextFormField).last, 'solo de prueba');
    await tester.tap(find.byTooltip('Mostrar contraseña'));
    await tester.pumpAndSettle();
    expect(password().obscureText, isFalse);
    await tester.tap(find.text('Crear una cuenta'));
    await tester.pumpAndSettle();
    expect(password().obscureText, isTrue);
    expect(password().controller.text, isEmpty);
    expect(find.text('Crear cuenta'), findsOneWidget);
    await tester.tap(find.text('Crear cuenta'));
    await tester.pumpAndSettle();
    expect(find.text('Introduce tu contraseña'), findsOneWidget);
  });
}
