import 'package:flutter/material.dart';

import '../../../../core/widgets/app_gap.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../widgets/doctor_home_header.dart';
import '../widgets/doctor_home_quick_actions.dart';
import '../widgets/doctor_today_summary_card.dart';

class DoctorHomePage extends StatelessWidget {
  const DoctorHomePage({super.key});

  static const routeName = 'doctor-home';
  static const routePath = '/doctor-home';

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DoctorHomeHeader(),
            AppGap.xxl(),
            DoctorTodaySummaryCard(),
            AppGap.xxl(),
            DoctorHomeQuickActions(),
          ],
        ),
      ),
    );
  }
}
