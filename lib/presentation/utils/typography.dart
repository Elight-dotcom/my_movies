import 'package:flutter/material.dart';
import 'package:my_movies/presentation/utils/colors.dart';

class MTypography {
  static const TextStyle titleLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: MColors.text,
    letterSpacing: 0.15,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: MColors.text,
    letterSpacing: 0.15,
  );
  static const TextStyle heading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: MColors.text,
    letterSpacing: 0.1,
  );

  static const TextStyle subHeading = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: MColors.textSecondary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: MColors.text,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: MColors.text,
    height: 1.4,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: MColors.textSecondary,
    letterSpacing: 0.4,
  );

  static const TextStyle captionDisabled = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: MColors.textDisabled,
    letterSpacing: 0.4,
  );

  static const TextStyle captionAccent = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: MColors.accent,
  );
}
