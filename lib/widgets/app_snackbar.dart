import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnackbar {
  AppSnackbar._();

  static void success(String message) {
    _show(title: 'Success', message: message, backgroundColor: Colors.green);
  }

  static void error(String message) {
    _show(title: 'Error', message: message, backgroundColor: Colors.red);
  }

  static void warning(String message) {
    _show(title: 'Warning', message: message, backgroundColor: Colors.orange);
  }

  static void info(String message) {
    _show(title: 'Info', message: message, backgroundColor: Colors.blue);
  }

  static void _show({
    required String title,
    required String message,
    required Color backgroundColor,
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }
}
