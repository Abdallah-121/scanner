import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_gap.dart';

class ScannerScheduleHeader extends StatelessWidget {
  const ScannerScheduleHeader({super.key, required this.scanner});

  final ScannerEntity scanner;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        context.responsiveValue(mobile: 22, tablet: 28, desktop: 32),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppShadows.medium,
      ),
      child: Row(
        children: [
          Container(
            width: context.responsiveValue(mobile: 72, tablet: 82, desktop: 88),
            height: context.responsiveValue(
              mobile: 72,
              tablet: 82,
              desktop: 88,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: const Icon(
              Icons.document_scanner_outlined,
              color: Colors.white,
              size: 42,
            ),
          ),
          const AppGap.horizontalLg(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scanner.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: context.responsiveValue(
                      mobile: 25,
                      tablet: 30,
                      desktop: 32,
                    ),
                    fontWeight: FontWeight.w900,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  scanner.description.isEmpty
                      ? 'اختر موعداً مناسباً بين 12:00 والـ 9:00'
                      : scanner.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: context.responsiveValue(
                      mobile: 14,
                      tablet: 15,
                      desktop: 16,
                    ),
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 14),
                const _HeaderBadge(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderBadge extends StatelessWidget {
  const _HeaderBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Text(
        'مدة الموعد: ساعة واحدة',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
