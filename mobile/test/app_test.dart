import 'package:amino/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('La raíz muestra la identidad de la app', (tester) async {
    await tester.pumpWidget(const AminoApp());
    expect(find.text('Amino'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
