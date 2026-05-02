import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../constants/app_strings.dart';

class PermissionManager {
  static Future<void> requestPermission({
    required BuildContext context,
    required Permission permission,
    required String title,
    required String message,
    required Function(bool isGranted) onStatus,
  }) async {
    final status = await permission.request();

    if (status.isGranted) {
      onStatus(true);
    } else if (status.isDenied) {
      onStatus(false);
      if (context.mounted) {
        _showRationaleDialog(context, title, message, () {
          requestPermission(
            context: context,
            permission: permission,
            title: title,
            message: message,
            onStatus: onStatus,
          );
        });
      }
    } else if (status.isPermanentlyDenied) {
      onStatus(false);
      if (context.mounted) {
        _showSettingsDialog(context, title, message);
      }
    }
  }

  static void _showRationaleDialog(
    BuildContext context,
    String title,
    String message,
    VoidCallback onRetry,
  ) {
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
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onRetry();
            },
            child: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }

  static void _showSettingsDialog(
    BuildContext context,
    String title,
    String message,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text('$message${AppStrings.enableInSettings}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text(AppStrings.openSettings),
          ),
        ],
      ),
    );
  }
}
