import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppGap {
  AppGap._();

  // Vertical
  static Widget get h4 => SizedBox(height: 4.h);
  static Widget get h8 => SizedBox(height: 8.h);
  static Widget get h12 => SizedBox(height: 12.h);
  static Widget get h16 => SizedBox(height: 16.h);
  static Widget get h24 => SizedBox(height: 24.h);
  static Widget get h28 => SizedBox(height: 28.h);
  static Widget get h32 => SizedBox(height: 32.h);

  // Horizontal
  static Widget get w4 => SizedBox(width: 4.w);
  static Widget get w8 => SizedBox(width: 8.w);
  static Widget get w16 => SizedBox(width: 16.w);
}
