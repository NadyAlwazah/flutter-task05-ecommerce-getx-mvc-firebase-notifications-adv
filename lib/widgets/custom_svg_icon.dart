import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvgIcon extends StatelessWidget {
  final String asset;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const CustomSvgIcon({
    super.key,
    required this.asset,
    required this.width,
    required this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SvgPicture.asset(asset, width: width, height: height),
    );
  }
}
