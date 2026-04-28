import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:seraj/app/responsive/responsive_context_extension.dart';
import 'package:seraj/features/booking/presentation/cubit/scanner_schedule_state.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';

class TimeSlotCard extends StatelessWidget {
  const TimeSlotCard({
    super.key,
    required this.slot,
    required this.onTap,
    required this.isLoading,
  });

  final TimeSlotItem slot;
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final isBooked = slot.isBooked;
    final isVerySmall = context.screenWidth < 380;

    final padding = context.responsiveValue(
      mobile: isVerySmall ? 14 : 15,
      tablet: 16,
      desktop: 18,
    );

    final clockSize = context.responsiveValue(
      mobile: isVerySmall ? 54 : 62,
      tablet: 70,
      desktop: 74,
    );

    final startFontSize = context.responsiveValue(
      mobile: isVerySmall ? 16 : 18,
      tablet: 19,
      desktop: 20,
    );

    final endFontSize = context.responsiveValue(
      mobile: isVerySmall ? 11 : 12,
      tablet: 12,
      desktop: 13,
    );

    return Material(
      color: isBooked ? AppColors.surfaceVariant : AppColors.surface,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(26),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.all(padding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            boxShadow: isBooked ? null : AppShadows.soft,
            border: Border.all(
              color: isBooked
                  ? AppColors.border
                  : AppColors.primary.withValues(alpha: 0.18),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final useHorizontalLayout = constraints.maxWidth > 260;

              if (useHorizontalLayout) {
                return _HorizontalTimeSlotContent(
                  slot: slot,
                  isBooked: isBooked,
                  isLoading: isLoading,
                  clockSize: clockSize,
                  startFontSize: startFontSize,
                  endFontSize: endFontSize,
                );
              }

              return _VerticalTimeSlotContent(
                slot: slot,
                isBooked: isBooked,
                isLoading: isLoading,
                clockSize: clockSize,
                startFontSize: startFontSize,
                endFontSize: endFontSize,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _VerticalTimeSlotContent extends StatelessWidget {
  const _VerticalTimeSlotContent({
    required this.slot,
    required this.isBooked,
    required this.isLoading,
    required this.clockSize,
    required this.startFontSize,
    required this.endFontSize,
  });

  final TimeSlotItem slot;
  final bool isBooked;
  final bool isLoading;
  final double clockSize;
  final double startFontSize;
  final double endFontSize;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ClockFace(
            startTime: slot.startTime,
            isBooked: isBooked,
            size: clockSize,
          ),
          const SizedBox(height: 12),
          _TimeTexts(
            slot: slot,
            isBooked: isBooked,
            startFontSize: startFontSize,
            endFontSize: endFontSize,
          ),
          const SizedBox(height: 10),
          _SlotBottomStatus(isBooked: isBooked, isLoading: isLoading),
        ],
      ),
    );
  }
}

class _HorizontalTimeSlotContent extends StatelessWidget {
  const _HorizontalTimeSlotContent({
    required this.slot,
    required this.isBooked,
    required this.isLoading,
    required this.clockSize,
    required this.startFontSize,
    required this.endFontSize,
  });

  final TimeSlotItem slot;
  final bool isBooked;
  final bool isLoading;
  final double clockSize;
  final double startFontSize;
  final double endFontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ClockFace(
          startTime: slot.startTime,
          isBooked: isBooked,
          size: clockSize,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _TimeTexts(
            slot: slot,
            isBooked: isBooked,
            startFontSize: startFontSize,
            endFontSize: endFontSize,
          ),
        ),
        const SizedBox(width: 10),
        _SlotBottomStatus(isBooked: isBooked, isLoading: isLoading),
      ],
    );
  }
}

class _TimeTexts extends StatelessWidget {
  const _TimeTexts({
    required this.slot,
    required this.isBooked,
    required this.startFontSize,
    required this.endFontSize,
  });

  final TimeSlotItem slot;
  final bool isBooked;
  final double startFontSize;
  final double endFontSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          _formatTimeLabel(slot.startTime),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isBooked ? AppColors.textMuted : AppColors.textPrimary,
            fontSize: startFontSize,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'إلى ${_formatTimeLabel(slot.endTime)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isBooked ? AppColors.textMuted : AppColors.textSecondary,
            fontSize: endFontSize,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  String _formatTimeLabel(String value) {
    final hour = int.parse(value.split(':').first);

    if (hour == 12) return '12:00 PM';
    if (hour > 12) return '${hour - 12}:00 PM';
    return '$hour:00 AM';
  }
}

class _SlotBottomStatus extends StatelessWidget {
  const _SlotBottomStatus({required this.isBooked, required this.isLoading});

  final bool isBooked;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.4,
          color: AppColors.primary,
        ),
      );
    }

    return _SlotStatusBadge(isBooked: isBooked);
  }
}

class _ClockFace extends StatelessWidget {
  const _ClockFace({
    required this.startTime,
    required this.isBooked,
    required this.size,
  });

  final String startTime;
  final bool isBooked;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ClockPainter(
        hour: int.parse(startTime.split(':').first),
        isBooked: isBooked,
      ),
      child: SizedBox(
        width: size,
        height: size,
        child: Center(
          child: Icon(
            isBooked ? Icons.lock_outline_rounded : Icons.schedule_rounded,
            color: isBooked ? AppColors.textMuted : AppColors.primary,
            size: size * 0.36,
          ),
        ),
      ),
    );
  }
}

class _ClockPainter extends CustomPainter {
  _ClockPainter({required this.hour, required this.isBooked});

  final int hour;
  final bool isBooked;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    final bgPaint = Paint()
      ..color = isBooked
          ? AppColors.disabled.withValues(alpha: 0.25)
          : AppColors.primary.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = isBooked ? AppColors.border : AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;

    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawCircle(center, radius - 1.2, borderPaint);

    final normalizedHour = hour > 12 ? hour - 12 : hour;
    final angle = (normalizedHour / 12) * 2 * math.pi - math.pi / 2;

    final handPaint = Paint()
      ..color = isBooked ? AppColors.textMuted : AppColors.primary
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final handEnd = Offset(
      center.dx + math.cos(angle) * radius * 0.52,
      center.dy + math.sin(angle) * radius * 0.52,
    );

    canvas.drawLine(center, handEnd, handPaint);

    final minutePaint = Paint()
      ..color = isBooked ? AppColors.textMuted : AppColors.secondary
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      center,
      Offset(center.dx, center.dy - radius * 0.42),
      minutePaint,
    );

    final dotPaint = Paint()
      ..color = isBooked ? AppColors.textMuted : AppColors.primary;

    canvas.drawCircle(center, 3.6, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _ClockPainter oldDelegate) {
    return oldDelegate.hour != hour || oldDelegate.isBooked != isBooked;
  }
}

class _SlotStatusBadge extends StatelessWidget {
  const _SlotStatusBadge({required this.isBooked});

  final bool isBooked;

  @override
  Widget build(BuildContext context) {
    final color = isBooked ? AppColors.error : AppColors.success;
    final text = isBooked ? 'محجوز' : 'متاح';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        maxLines: 1,
        style: TextStyle(
          color: color,
          fontSize: context.screenWidth < 380 ? 11 : 12,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
