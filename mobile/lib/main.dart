import 'theme.dart';
import 'package:flutter/material.dart';

void main() => runApp(const AminoApp());

class AminoApp extends StatelessWidget {
  const AminoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Amino',
    debugShowCheckedModeBanner: false,
    theme: aminoTheme(Brightness.light),
    darkTheme: aminoTheme(Brightness.dark),
    home: const Scaffold(
      body: SafeArea(child: Center(child: Brand())),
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
