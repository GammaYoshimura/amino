import 'package:flutter/material.dart';

class AsyncStateBanner extends StatelessWidget {
  const AsyncStateBanner({
    super.key,
    required this.loading,
    required this.error,
    required this.empty,
    required this.emptyMessage,
    required this.onRetry,
  });

  final bool loading;
  final String? error;
  final bool empty;
  final String emptyMessage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (loading) return const LinearProgressIndicator();
    if (error != null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  Icons.wifi_off_rounded,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  error!,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              IconButton.filledTonal(
                onPressed: onRetry,
                tooltip: 'Reintentar',
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
        ),
      );
    }
    if (empty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
          child: Column(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xffeee6ff), Color(0xffffe8ed)],
                  ),
                  borderRadius: BorderRadius.circular(21),
                ),
                child: const Icon(
                  Icons.bubble_chart_rounded,
                  color: Color(0xff6237d8),
                  size: 31,
                ),
              ),
              const SizedBox(height: 13),
              Text(
                'Aquí empieza algo nuevo',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                emptyMessage,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
