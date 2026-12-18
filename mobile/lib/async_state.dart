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
      return ListTile(
        title: Text(error!),
        trailing: IconButton(
          onPressed: onRetry,
          tooltip: 'Reintentar',
          icon: const Icon(Icons.refresh),
        ),
      );
    }
    if (empty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text(emptyMessage, textAlign: TextAlign.center),
      );
    }
    return const SizedBox.shrink();
  }
}
