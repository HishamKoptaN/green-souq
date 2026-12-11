import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/start_view.dart';
import '../theme/extensions/theme_ext.dart';

abstract class ErrorPageBuilder {
  static Widget build(BuildContext context, {String? message}) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(StartView.routeName),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: context.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              message ?? 'An unexpected error occurred',
              style: context.textTheme.titleMedium,
              textAlign: .center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                context.go(StartView.routeName);
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
