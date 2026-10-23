import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppGap {
  AppGap._();

  static Widget h(double value) => SizedBox(height: value.h);
  static Widget w(double value) => SizedBox(width: value.w);

  // Vertical
  static Widget get h4 => h(4);
  static Widget get h8 => h(8);
  static Widget get h12 => h(12);
  static Widget get h13 => h(13);
  static Widget get h16 => h(16);
  static Widget get h18 => h(18);
  static Widget get h24 => h(24);
  static Widget get h32 => h(32);

  // Horizontal
  static Widget get w4 => w(4);
  static Widget get w8 => w(8);
  static Widget get w16 => w(16);
  static Widget get w24 => w(24);
}
