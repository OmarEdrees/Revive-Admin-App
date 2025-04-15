import 'package:flutter/material.dart';
import 'package:revive_admin/app/my_app.dart';
import 'package:revive_admin/core/utilies/colors/app_colors.dart';

void customDialog({
  required String message,
  required String confirmText,
  required String cancelText,
  required VoidCallback onConfirm,
  required VoidCallback onCancel,
}) {
  showDialog(
    context: navigatorKey.currentState!.context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: _buildDialogContent(
          context,
          message,
          confirmText,
          cancelText,
          onConfirm,
          onCancel,
        ),
      );
    },
  );
}

// محتوى الديالوج
Widget _buildDialogContent(
  BuildContext context,
  String message,
  String confirmText,
  String cancelText,
  VoidCallback onConfirm,
  VoidCallback onCancel,
) {
  return Container(
    padding: const EdgeInsets.all(20.0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          spreadRadius: 5,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // الرسالة
        Text(
          message,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        // زر التأكيد
        ElevatedButton(
          onPressed: onConfirm,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: Text(
            confirmText,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 10),
        // زر الإلغاء
        TextButton(
          onPressed: onCancel,
          style: TextButton.styleFrom(
              foregroundColor: Colors.grey.shade700,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppColors.secondryColor, width: 3),
                borderRadius: BorderRadius.circular(16.0),
              )),
          child: Text(
            cancelText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}
