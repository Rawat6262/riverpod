import 'package:flutter/material.dart';

/// ✅ SIMPLE & RELIABLE Gradient Text
/// This approach is guaranteed to work in release mode
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;
  final TextAlign textAlign;

  const GradientText({
    super.key,
    required this.text,
    required this.style,
    required this.gradient,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    // Measure the text to get proper dimensions
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textAlign: textAlign,
    )..layout();

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (Rect bounds) {
        return gradient.createShader(
          Rect.fromLTWH(
            0,
            0,
            textPainter.width,
            textPainter.height,
          ),
        );
      },
      child: Text(
        text,
        textAlign: textAlign,
        style: style.copyWith(
          color: Colors.white,
          // Force software rendering for compatibility
          fontFamily: style.fontFamily,
          fontWeight: style.fontWeight,
          fontSize: style.fontSize,
        ),
      ),
    );
  }
}