import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seraj/features/scanner/presentation/cubit/scanners_state.dart';

import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_loader.dart';
import '../cubit/scanners_cubit.dart';
import 'scanners_empty_view.dart';
import 'scanners_error_view.dart';
import 'scanners_grid.dart';
import 'scanners_header.dart';

class ScannersBody extends StatelessWidget {
  const ScannersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScannersCubit, ScannersState>(
      builder: (context, state) {
        if (state is ScannersLoading || state is ScannersInitial) {
          return const AppLoader(message: 'جاري تحميل السكنرات...');
        }

        if (state is ScannersFailure) {
          return ScannersErrorView(
            message: state.message,
            onRetry: () {
              context.read<ScannersCubit>().getActiveScanners();
            },
          );
        }

        if (state is ScannersEmpty) {
          return const ScannersEmptyView();
        }

        if (state is ScannersLoaded) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScannersHeader(),
                const AppGap.xxl(),
                ScannersGrid(scanners: state.scanners),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
