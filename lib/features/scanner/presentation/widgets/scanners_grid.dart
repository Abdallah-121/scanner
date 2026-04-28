import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/booking/presentation/pages/scanner_schedule_page.dart';

import '../../domain/entities/scanner_entity.dart';
import 'scanner_card.dart';

class ScannersGrid extends StatelessWidget {
  const ScannersGrid({super.key, required this.scanners});

  final List<ScannerEntity> scanners;

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = context.responsiveValue(
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    final spacing = context.responsiveValue(
      mobile: 14.0,
      tablet: 16.0,
      desktop: 18.0,
    );

    final childAspectRatio = context.responsiveValue(
      mobile: 1.45,
      tablet: 1.05,
      desktop: 1.0,
    );

    return SliverGrid(
      delegate: SliverChildBuilderDelegate((context, index) {
        final scanner = scanners[index];

        return ScannerCard(
          scanner: scanner,
          onTap: () {
            context.push(ScannerSchedulePage.routePath, extra: scanner);
          },
        );
      }, childCount: scanners.length),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount.toInt(),
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
    );
  }
}
