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
    if (context.isMobile) {
      return Column(
        children: [
          for (final scanner in scanners) ...[
            ScannerCard(
              scanner: scanner,
              onTap: () {
                context.push(ScannerSchedulePage.routePath, extra: scanner);
              },
            ),
            const SizedBox(height: 16),
          ],
        ],
      );
    }

    return GridView.builder(
      itemCount: scanners.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: context.isTablet ? 2 : 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: context.responsiveValue(
          mobile: 2.4,
          tablet: 1.65,
          desktop: 1.7,
        ),
      ),
      itemBuilder: (context, index) {
        final scanner = scanners[index];

        return ScannerCard(
          scanner: scanner,
          onTap: () {
            // لاحقاً: نفتح صفحة مواعيد السكنر
          },
        );
      },
    );
  }
}
