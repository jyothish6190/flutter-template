import 'package:flutter/material.dart';

/// A thin vertical divider line for use in rows (e.g. between stat items).
class AppVerticalDivider extends StatelessWidget {
  final double? height;
  final double? width;
  final Color? color;

  const AppVerticalDivider({
    super.key,
    this.height = 30,
    this.width = 1,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      color: color ?? Colors.grey.shade300,
    );
  }
}
