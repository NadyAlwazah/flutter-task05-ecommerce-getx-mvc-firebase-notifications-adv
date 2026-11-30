import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnackbar {
  AppSnackbar._();

  static void success({String title = 'Success', required String message}) {
    _show(title: title, message: message, backgroundColor: Colors.green);
  }

  static void error({String title = 'Error', required String message}) {
    _show(title: title, message: message, backgroundColor: Colors.red);
  }

  static void warning({String title = 'Warning', required String message}) {
    _show(title: title, message: message, backgroundColor: Colors.orange);
  }

  static void info({String title = 'Info', required String message}) {
    _show(title: title, message: message, backgroundColor: Colors.blue);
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
