import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_text_field.dart';

class AddScannerSheet extends StatefulWidget {
  const AddScannerSheet({
    super.key,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final bool isSubmitting;
  final void Function({required String name, required String description})
  onSubmit;

  static Future<void> show(
    BuildContext context, {
    required bool isSubmitting,
    required void Function({required String name, required String description})
    onSubmit,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return AddScannerSheet(isSubmitting: isSubmitting, onSubmit: onSubmit);
      },
    );
  }

  @override
  State<AddScannerSheet> createState() => _AddScannerSheetState();
}

class _AddScannerSheetState extends State<AddScannerSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop();

    widget.onSubmit(
      name: _nameController.text,
      description: _descriptionController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const AppGap.xl(),
              const Text(
                'إضافة سكنر جديد',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const AppGap.xxl(),
              AppTextField(
                controller: _nameController,
                labelText: 'اسم السكنر',
                hintText: 'Scanner 1',
                prefixIcon: Icons.document_scanner_outlined,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  final name = value?.trim() ?? '';

                  if (name.isEmpty) {
                    return 'أدخل اسم السكنر';
                  }

                  return null;
                },
              ),
              const AppGap.lg(),
              AppTextField(
                controller: _descriptionController,
                labelText: 'الوصف',
                hintText: 'السكنر الرئيسي في المخبر',
                prefixIcon: Icons.description_outlined,
                maxLines: 3,
              ),
              const AppGap.xxl(),
              AppButton(
                text: 'حفظ السكنر',
                icon: Icons.check_rounded,
                isLoading: widget.isSubmitting,
                onPressed: widget.isSubmitting ? null : _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
