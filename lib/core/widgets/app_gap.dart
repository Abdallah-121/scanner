// ignore_for_file: unused_element

import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

class AppGap extends StatelessWidget {
  const AppGap._({required this.size, required this.axis});

  final double size;
  final Axis axis;

  const AppGap.xs({super.key}) : size = AppSpacing.xs, axis = Axis.vertical;

  const AppGap.sm({super.key}) : size = AppSpacing.sm, axis = Axis.vertical;

  const AppGap.md({super.key}) : size = AppSpacing.md, axis = Axis.vertical;

  const AppGap.lg({super.key}) : size = AppSpacing.lg, axis = Axis.vertical;

  const AppGap.xl({super.key}) : size = AppSpacing.xl, axis = Axis.vertical;

  const AppGap.xxl({super.key}) : size = AppSpacing.xxl, axis = Axis.vertical;

  const AppGap.horizontalSm({super.key})
    : size = AppSpacing.sm,
      axis = Axis.horizontal;

  const AppGap.horizontalMd({super.key})
    : size = AppSpacing.md,
      axis = Axis.horizontal;

  const AppGap.horizontalLg({super.key})
    : size = AppSpacing.lg,
      axis = Axis.horizontal;

  @override
  Widget build(BuildContext context) {
    if (axis == Axis.horizontal) {
      return SizedBox(width: size);
    }

    return SizedBox(height: size);
  }
}
