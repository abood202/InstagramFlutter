import 'package:flutter/material.dart';
class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.maxLines = 1,
    this.fontWeight= FontWeight.normal,
    this.color = Colors.white,
    this.fontSize = 16,
  });

  final String text;
  final int maxLines;
  final FontWeight fontWeight;
  final Color color;
  final double fontSize;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color : color,
      ),
    );
  }
}
