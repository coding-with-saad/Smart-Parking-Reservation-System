
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppHelpers {
  AppHelpers._();

  // Show success message
  static void showSuccess(
    BuildContext context,
    String message,
  ) {
    _showSnackBar(
      context,
      message,
      AppColors.success,
    );
  }

  // Show error message
  static void showError(
    BuildContext context,
    String message,
  ) {
    _showSnackBar(
      context,
      message,
      AppColors.error,
    );
  }

  // Show information message
  static void showInfo(
    BuildContext context,
    String message,
  ) {
    _showSnackBar(
      context,
      message,
      AppColors.info,
    );
  }

  // Common snackbar
  static void _showSnackBar(
    BuildContext context,
    String message,
    Color backgroundColor,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 3),
        ),
      );
  }

  // Format parking price
  static String formatPrice(double price) {
    return 'Rs. ${price.toStringAsFixed(0)}';
  }

  // Format distance
  static String formatDistance(double distanceInMeters) {
    if (distanceInMeters >= 1000) {
      return '${(distanceInMeters / 1000).toStringAsFixed(1)} km';
    }

    return '${distanceInMeters.toStringAsFixed(0)} m';
  }

  // Show confirmation dialog
  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(cancelText),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(confirmText),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }
}
