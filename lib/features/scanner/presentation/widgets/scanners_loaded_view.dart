import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../domain/entities/scanner_entity.dart';
import 'scanners_grid.dart';
import 'scanners_hero_header.dart';

class ScannersLoadedView extends StatelessWidget {
  const ScannersLoadedView({super.key, required this.scanners});

  final List<ScannerEntity> scanners;

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = context.responsiveValue(
      mobile: 16.0,
      tablet: 24.0,
      desktop: 32.0,
    );

    final verticalPadding = context.responsiveValue(
      mobile: 18.0,
      tablet: 24.0,
      desktop: 28.0,
    );

    final maxWidth = context.responsiveValue(
      mobile: double.infinity,
      tablet: 900.0,
      desktop: 1180.0,
    );

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                verticalPadding,
                horizontalPadding,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: ScannersHeroHeader(scannersCount: scanners.length),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                20,
                horizontalPadding,
                28,
              ),
              sliver: ScannersGrid(scanners: scanners),
            ),
          ],
        ),
      ),
    );
  }
}
