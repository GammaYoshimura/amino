import 'package:flutter/material.dart';

void main() => runApp(const AminoApp());

class AminoApp extends StatelessWidget {
  const AminoApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    title: 'Amino',
    debugShowCheckedModeBanner: false,
    home: Scaffold(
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
      const Icon(Icons.bubble_chart_rounded, size: 44),
      const SizedBox(width: 6),
      Text('Amino', style: Theme.of(context).textTheme.headlineLarge),
    ],
  );
}
