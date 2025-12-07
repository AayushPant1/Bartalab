import 'package:flutter/material.dart';

enum SnackbarType { info, success, error }

class CustomSnackbar {
  static void show(
    BuildContext context,
    String message, {
    SnackbarType type = SnackbarType.info,
    Duration duration = const Duration(seconds: 2),
  }) {
    Color backgroundColor;
    Icon icon;

    switch (type) {
      case SnackbarType.success:
        backgroundColor = Colors.green.shade600;
        icon = const Icon(Icons.check_circle, color: Colors.white);
        break;
      case SnackbarType.error:
        backgroundColor = Colors.red.shade600;
        icon = const Icon(Icons.error, color: Colors.white);
        break;
      case SnackbarType.info:
        backgroundColor = Colors.blue.shade600;
        icon = const Icon(Icons.info, color: Colors.white);
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            icon,
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
        duration: duration,
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
    );
  }
}
