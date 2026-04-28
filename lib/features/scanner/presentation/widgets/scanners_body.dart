import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_loader.dart';
import '../cubit/scanners_cubit.dart';
import '../cubit/scanners_state.dart';
import 'scanners_empty_view.dart';
import 'scanners_error_view.dart';
import 'scanners_loaded_view.dart';

class ScannersBody extends StatelessWidget {
  const ScannersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFF6F8FC),
      child: SafeArea(
        child: BlocBuilder<ScannersCubit, ScannersState>(
          builder: (context, state) {
            if (state is ScannersLoading || state is ScannersInitial) {
              return const AppLoader(message: 'جاري تحميل السكنرات...');
            }

            if (state is ScannersFailure) {
              return ScannersErrorView(
                message: state.message,
                onRetry: context.read<ScannersCubit>().getActiveScanners,
              );
            }

            if (state is ScannersEmpty) {
              return const ScannersEmptyView();
            }

            if (state is ScannersLoaded) {
              return ScannersLoadedView(scanners: state.scanners);
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
