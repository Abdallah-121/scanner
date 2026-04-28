import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/scanner/presentation/cubit/manage_scanners_state.dart';

import '../../../../core/feedback/app_snackbar.dart';
import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_loader.dart';
import '../cubit/manage_scanners_cubit.dart';
import 'add_scanner_sheet.dart';
import 'admin_scanner_card.dart';
import 'manage_scanners_header.dart';

class ManageScannersBody extends StatelessWidget {
  const ManageScannersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ManageScannersCubit, ManageScannersState>(
      listenWhen: (previous, current) {
        return current is ManageScannersLoaded &&
            (current.successMessage != null || current.failureMessage != null);
      },
      listener: (context, state) {
        if (state is! ManageScannersLoaded) return;

        if (state.successMessage != null) {
          AppSnackbar.showSuccess(context, message: state.successMessage!);
        }

        if (state.failureMessage != null) {
          AppSnackbar.showError(context, message: state.failureMessage!);
        }
      },
      builder: (context, state) {
        if (state is ManageScannersLoading || state is ManageScannersInitial) {
          return const AppLoader(message: 'جاري تحميل السكنرات...');
        }

        if (state is ManageScannersFailure) {
          return Center(child: Text(state.message));
        }

        if (state is ManageScannersLoaded) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ManageScannersHeader(
                  onAddPressed: () {
                    AddScannerSheet.show(
                      context,
                      isSubmitting: state.isSubmitting,
                      onSubmit: ({required name, required description}) {
                        context.read<ManageScannersCubit>().createScanner(
                          name: name,
                          description: description,
                        );
                      },
                    );
                  },
                ),
                const AppGap.xxl(),
                if (state.scanners.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 80),
                      child: Text('لا يوجد سكنرات بعد'),
                    ),
                  )
                else
                  Column(
                    children: [
                      for (final scanner in state.scanners) ...[
                        AdminScannerCard(
                          scanner: scanner,
                          isUpdating: state.updatingScannerId == scanner.id,
                          onToggleStatus: () {
                            context
                                .read<ManageScannersCubit>()
                                .toggleScannerStatus(scanner: scanner);
                          },
                        ),
                        const AppGap.lg(),
                      ],
                    ],
                  ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
