import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BrandName extends StatelessWidget {
  const BrandName({
    super.key,
    this.text = 'Ramzy',
    this.fontSize = 22,
    this.color = const Color(0xFFE8E8E8),
  });

  final String text;
  final double fontSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text(
        text,
        style: GoogleFonts.cormorantGaramond(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w300,
          fontStyle: FontStyle.italic,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
