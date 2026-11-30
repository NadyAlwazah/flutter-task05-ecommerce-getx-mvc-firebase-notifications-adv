import 'dart:developer';
import 'dart:io';

import 'package:flutter/services.dart';

class NativeSecurityService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.ecommerce/security',
  );

  /// true = الجهاز غير آمن
  Future<bool> isDeviceRooted() async {
    //  فقط Android الفحص مطلوب على
    if (!Platform.isAndroid) return false;

    try {
      final result = await _channel.invokeMethod<bool>('isDeviceRooted');
      return result ?? true;
    } on PlatformException catch (e) {
      log('Root check failed: $e');
      return true;
    } on MissingPluginException catch (e) {
      log('Native channel missing: $e');
      return true;
    }
  }
}
