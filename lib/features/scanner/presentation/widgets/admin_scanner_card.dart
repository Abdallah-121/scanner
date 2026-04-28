import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/scanner_entity.dart';

class AdminScannerCard extends StatelessWidget {
  const AdminScannerCard({
    super.key,
    required this.scanner,
    required this.isUpdating,
    required this.onToggleStatus,
  });

  final ScannerEntity scanner;
  final bool isUpdating;
  final VoidCallback onToggleStatus;

  @override
  Widget build(BuildContext context) {
    final statusColor = scanner.isActive ? AppColors.success : AppColors.error;
    final statusText = scanner.isActive ? 'مفعل' : 'معطل';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(26),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.document_scanner_outlined,
                  color: AppColors.primary,
                  size: 31,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scanner.name,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      scanner.description.isEmpty
                          ? 'لا يوجد وصف'
                          : scanner.description,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          AppButton(
            text: scanner.isActive ? 'تعطيل السكنر' : 'تفعيل السكنر',
            icon: scanner.isActive
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            type: scanner.isActive
                ? AppButtonType.danger
                : AppButtonType.primary,
            isLoading: isUpdating,
            onPressed: isUpdating ? null : onToggleStatus,
          ),
        ],
      ),
    );
  }
}
