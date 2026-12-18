import 'package:amino/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'Cambiar de comunidad conserva su propio acento y el tema global',
    (tester) async {
      final global = aminoTheme(Brightness.light);
      final red = communityTheme(global, Colors.red);
      final blue = communityTheme(global, Colors.blue);
      Widget display(ThemeData selected) => MaterialApp(
        theme: global,
        home: Builder(
          builder: (outer) => Column(
            children: [
              Text(
                'global',
                style: TextStyle(color: Theme.of(outer).colorScheme.primary),
              ),
              Theme(
                data: selected,
                child: Builder(
                  builder: (inner) => Text(
                    'comunidad',
                    style: TextStyle(
                      color: Theme.of(
                        inner,
                      ).extension<CommunityStyle>()!.accent,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
      for (final (theme, color) in [
        (red, Colors.red),
        (blue, Colors.blue),
        (red, Colors.red),
      ]) {
        await tester.pumpWidget(display(theme));
        expect(tester.widget<Text>(find.text('comunidad')).style!.color, color);
        expect(
          tester.widget<Text>(find.text('global')).style!.color,
          global.colorScheme.primary,
        );
      }
    },
  );
}
