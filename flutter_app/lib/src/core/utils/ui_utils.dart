import 'package:flutter/material.dart';
import '../constants/app_strings.dart';

class UIUtils {
  /// Shows a common error snackbar with an optional retry callback.
  static void showErrorSnackBar({
    required BuildContext context,
    required String message,
    VoidCallback? onRetry,
    String retryLabel = AppStrings.retry,
    Duration duration = const Duration(seconds: 4),
    Color? backgroundColor,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor ?? Colors.red.shade700,
        behavior: SnackBarBehavior.fixed,
        duration: duration,
        action: onRetry != null
            ? SnackBarAction(
                label: retryLabel,
                textColor: Colors.white,
                onPressed: onRetry,
              )
            : null,
      ),
    );
  }

  /// Shows a common error dialog with an optional retry callback.
  static void showErrorDialog({
    required BuildContext context,
    required String title,
    required String message,
    VoidCallback? onRetry,
    String retryLabel = AppStrings.retry,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          if (onRetry != null)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                onRetry();
              },
              child: Text(retryLabel),
            ),
        ],
      ),
    );
  }

  /// Shows a loading overlay or dialog
  static void showLoadingDialog(BuildContext context, [String? message]) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 24),
            Text(message ?? AppStrings.pleaseWait),
          ],
        ),
      ),
    );
  }
}
