import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../scanner/presentation/pages/scanners_page.dart';

class DoctorHomeHeroBookingCard extends StatelessWidget {
  const DoctorHomeHeroBookingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        context.responsiveValue(mobile: 22, tablet: 28, desktop: 34),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(
          context.responsiveValue(mobile: 34, tablet: 42, desktop: 46),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.22),
            blurRadius: 42,
            offset: const Offset(0, 24),
          ),
        ],
      ),
      child: Stack(
        children: [
          const PositionedDirectional(
            top: -85,
            end: -70,
            child: _NeonCircle(size: 190, color: Color(0xFF38BDF8)),
          ),
          const PositionedDirectional(
            bottom: -100,
            start: -80,
            child: _NeonCircle(size: 210, color: Color(0xFF22C55E)),
          ),
          PositionedDirectional(
            top: 22,
            end: isMobile ? 18 : 28,
            child: Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white.withValues(alpha: 0.18),
              size: isMobile ? 52 : 72,
            ),
          ),
          isMobile ? const _HeroMobileContent() : const _HeroWideContent(),
        ],
      ),
    );
  }
}

class _HeroMobileContent extends StatelessWidget {
  const _HeroMobileContent();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ScannerBadge(),
        SizedBox(height: 22),
        _HeroText(),
        SizedBox(height: 28),
        _BookScannerButton(),
      ],
    );
  }
}

class _HeroWideContent extends StatelessWidget {
  const _HeroWideContent();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_ScannerBadge(), SizedBox(height: 24), _HeroText()],
          ),
        ),
        SizedBox(width: 28),
        SizedBox(width: 260, child: _BookScannerButton()),
      ],
    );
  }
}

class _ScannerBadge extends StatelessWidget {
  const _ScannerBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 14, 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.document_scanner_rounded,
            color: Color(0xFF7DD3FC),
            size: 17,
          ),
          SizedBox(width: 7),
          Text(
            'حجز سكنر سريع',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'رتّب موعد المريض\nبشكل أسرع وأذكى',
          style: TextStyle(
            color: Colors.white,
            fontSize: context.responsiveValue(
              mobile: 32,
              tablet: 40,
              desktop: 46,
            ),
            fontWeight: FontWeight.w900,
            height: 1.08,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'ابدأ من اختيار السكنر، ثم حدّد الوقت المناسب للمريض بدون تعقيد.',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.72),
            fontSize: context.responsiveValue(
              mobile: 14,
              tablet: 15,
              desktop: 16,
            ),
            fontWeight: FontWeight.w600,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _BookScannerButton extends StatelessWidget {
  const _BookScannerButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: () => context.push(ScannersPage.routePath),
        borderRadius: BorderRadius.circular(24),
        child: Container(
          height: 76,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.12),
                blurRadius: 26,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add_circle_rounded,
                color: AppColors.primary,
                size: 28,
              ),
              SizedBox(width: 10),
              Text(
                'حجز موعد سكنر',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NeonCircle extends StatelessWidget {
  const _NeonCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.18),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
