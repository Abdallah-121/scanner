import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';

class ScannersHeroHeader extends StatelessWidget {
  const ScannersHeroHeader({super.key, required this.scannersCount});

  final int scannersCount;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        context.responsiveValue(mobile: 20.0, tablet: 24.0, desktop: 28.0),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF2563EB)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E3A8A).withValues(alpha: 0.20),
            blurRadius: 26,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            top: -30,
            end: -20,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          PositionedDirectional(
            bottom: -40,
            start: -20,
            child: Container(
              width: 95,
              height: 95,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeaderTopRow(scannersCount: scannersCount),
                const SizedBox(height: 18),
                const _HeaderTextContent(),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeaderTopRow(scannersCount: scannersCount),
                      const SizedBox(height: 18),
                      const _HeaderTextContent(),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                const Expanded(flex: 4, child: _HeaderSideCard()),
              ],
            ),
        ],
      ),
    );
  }
}

class _HeaderTopRow extends StatelessWidget {
  const _HeaderTopRow({required this.scannersCount});

  final int scannersCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.document_scanner_rounded,
            color: Colors.white,
            size: 30,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
          ),
          child: Text(
            '$scannersCount سكنر متاح',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderTextContent extends StatelessWidget {
  const _HeaderTextContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر السكنر المناسب\nوابدأ الحجز مباشرة',
          style: TextStyle(
            color: Colors.white,
            fontSize: context.responsiveValue(
              mobile: 28.0,
              tablet: 32.0,
              desktop: 36.0,
            ),
            fontWeight: FontWeight.w900,
            height: 1.12,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'استعرض الأجهزة المتاحة، ثم اختر الجهاز الأنسب لعرض الأوقات المتوفرة للمريض.',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.80),
            fontSize: context.responsiveValue(
              mobile: 14.0,
              tablet: 15.0,
              desktop: 16.0,
            ),
            fontWeight: FontWeight.w600,
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

class _HeaderSideCard extends StatelessWidget {
  const _HeaderSideCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.bolt_rounded, color: Color(0xFFFFD166), size: 26),
          SizedBox(height: 14),
          Text(
            'خطوة سريعة',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'اضغط على أي سكنر من القائمة للانتقال مباشرة إلى المواعيد المتاحة.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
