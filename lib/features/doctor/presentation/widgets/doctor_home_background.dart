import 'package:flutter/material.dart';

class DoctorHomeBackground extends StatelessWidget {
  const DoctorHomeBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [Color(0xFFF8FBFF), Color(0xFFEAF3FF), Color(0xFFFDFEFF)],
        ),
      ),
      child: Stack(
        children: [
          const _BackgroundGlow(
            top: -90,
            end: -80,
            size: 240,
            color: Color(0x333A86FF),
          ),
          const _BackgroundGlow(
            bottom: 120,
            start: -110,
            size: 260,
            color: Color(0x2250C878),
          ),
          const _BackgroundGlow(
            bottom: -120,
            end: -90,
            size: 240,
            color: Color(0x22FFB703),
          ),
          child,
        ],
      ),
    );
  }
}

class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow({
    this.top,
    this.bottom,
    this.start,
    this.end,
    required this.size,
    required this.color,
  });

  final double? top;
  final double? bottom;
  final double? start;
  final double? end;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: top,
      bottom: bottom,
      start: start,
      end: end,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}
