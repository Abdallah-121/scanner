import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_snackbar_type.dart';

class AppSnackbar {
  const AppSnackbar._();

  static void showSuccess(BuildContext context, {required String message}) {
    _show(context, message: message, type: AppSnackbarType.success);
  }

  static void showError(BuildContext context, {required String message}) {
    _show(context, message: message, type: AppSnackbarType.error);
  }

  static void showInfo(BuildContext context, {required String message}) {
    _show(context, message: message, type: AppSnackbarType.info);
  }

  static void _show(
    BuildContext context, {
    required String message,
    required AppSnackbarType type,
  }) {
    final color = switch (type) {
      AppSnackbarType.success => AppColors.success,
      AppSnackbarType.error => AppColors.error,
      AppSnackbarType.warning => AppColors.warning,
      AppSnackbarType.info => AppColors.info,
    };

    final icon = switch (type) {
      AppSnackbarType.success => Icons.check_circle_outline,
      AppSnackbarType.error => Icons.error_outline,
      AppSnackbarType.warning => Icons.warning_amber_rounded,
      AppSnackbarType.info => Icons.info_outline,
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: color,
          elevation: 0,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Row(
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
