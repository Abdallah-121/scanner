import 'dart:math' as math;

import 'package:flutter/material.dart';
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

    return Material(
      color: isBooked ? AppColors.surfaceVariant : AppColors.surface,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(28),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: isBooked ? null : AppShadows.soft,
            border: Border.all(
              color: isBooked
                  ? AppColors.border
                  : AppColors.primary.withValues(alpha: 0.18),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _ClockFace(startTime: slot.startTime, isBooked: isBooked),
              const SizedBox(height: 14),
              Text(
                _formatTimeLabel(slot.startTime),
                style: TextStyle(
                  color: isBooked ? AppColors.textMuted : AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'إلى ${_formatTimeLabel(slot.endTime)}',
                style: TextStyle(
                  color: isBooked
                      ? AppColors.textMuted
                      : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              if (isLoading)
                const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: AppColors.primary,
                  ),
                )
              else
                _SlotStatusBadge(isBooked: isBooked),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTimeLabel(String value) {
    final hour = int.parse(value.split(':').first);

    if (hour == 12) return '12:00 PM';
    if (hour > 12) return '${hour - 12}:00 PM';
    return '$hour:00 AM';
  }
}

class _ClockFace extends StatelessWidget {
  const _ClockFace({required this.startTime, required this.isBooked});

  final String startTime;
  final bool isBooked;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ClockPainter(
        hour: int.parse(startTime.split(':').first),
        isBooked: isBooked,
      ),
      child: SizedBox(
        width: 72,
        height: 72,
        child: Center(
          child: Icon(
            isBooked ? Icons.lock_outline_rounded : Icons.schedule_rounded,
            color: isBooked ? AppColors.textMuted : AppColors.primary,
            size: 26,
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
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;

    final handEnd = Offset(
      center.dx + math.cos(angle) * radius * 0.52,
      center.dy + math.sin(angle) * radius * 0.52,
    );

    canvas.drawLine(center, handEnd, handPaint);

    final minutePaint = Paint()
      ..color = isBooked ? AppColors.textMuted : AppColors.secondary
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      center,
      Offset(center.dx, center.dy - radius * 0.42),
      minutePaint,
    );

    final dotPaint = Paint()
      ..color = isBooked ? AppColors.textMuted : AppColors.primary;

    canvas.drawCircle(center, 4, dotPaint);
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
