import 'package:flutter/material.dart';

class AppRadius {
  const AppRadius._();

  static const double small = 8;
  static const double medium = 12;
  static const double large = 18;
  static const double extraLarge = 24;

  static BorderRadius get smallRadius => BorderRadius.circular(small);

  static BorderRadius get mediumRadius => BorderRadius.circular(medium);

  static BorderRadius get largeRadius => BorderRadius.circular(large);

  static BorderRadius get extraLargeRadius => BorderRadius.circular(extraLarge);
}
