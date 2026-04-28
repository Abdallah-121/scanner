import 'package:go_router/go_router.dart';
import 'package:seraj/features/admin/presentation/pages/admin_home_page.dart';
import 'package:seraj/features/booking/presentation/pages/admin_bookings_page.dart';
import 'package:seraj/features/booking/presentation/pages/my_bookings_page.dart';
import 'package:seraj/features/booking/presentation/pages/scanner_schedule_page.dart';
import 'package:seraj/features/doctor/presentation/pages/doctor_home_page.dart';
import 'package:seraj/features/notifications/presentation/pages/admin_notifications_page.dart';
import 'package:seraj/features/scanner/domain/entities/scanner_entity.dart';
import 'package:seraj/features/scanner/presentation/pages/manage_scanners_page.dart';
import 'package:seraj/features/scanner/presentation/pages/scanners_page.dart';

import '../../features/auth/presentation/pages/auth_gate_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AuthGatePage.routePath,
    routes: [
      GoRoute(
        path: AuthGatePage.routePath,
        name: AuthGatePage.routeName,
        builder: (context, state) => const AuthGatePage(),
      ),
      GoRoute(
        path: LoginPage.routePath,
        name: LoginPage.routeName,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RegisterPage.routePath,
        name: RegisterPage.routeName,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: AdminHomePage.routePath,
        name: AdminHomePage.routeName,
        builder: (context, state) => const AdminHomePage(),
      ),
      GoRoute(
        path: DoctorHomePage.routePath,
        name: DoctorHomePage.routeName,
        builder: (context, state) => const DoctorHomePage(),
      ),
      GoRoute(
        path: ScannersPage.routePath,
        name: ScannersPage.routeName,
        builder: (context, state) => const ScannersPage(),
      ),
      GoRoute(
        path: ScannerSchedulePage.routePath,
        name: ScannerSchedulePage.routeName,
        builder: (context, state) {
          final scanner = state.extra as ScannerEntity;

          return ScannerSchedulePage(scanner: scanner);
        },
      ),
      GoRoute(
        path: MyBookingsPage.routePath,
        name: MyBookingsPage.routeName,
        builder: (context, state) => const MyBookingsPage(),
      ),
      GoRoute(
        path: ManageScannersPage.routePath,
        name: ManageScannersPage.routeName,
        builder: (context, state) => const ManageScannersPage(),
      ),
      GoRoute(
        path: AdminBookingsPage.routePath,
        name: AdminBookingsPage.routeName,
        builder: (context, state) => const AdminBookingsPage(),
      ),
      GoRoute(
        path: AdminNotificationsPage.routePath,
        name: AdminNotificationsPage.routeName,
        builder: (context, state) => const AdminNotificationsPage(),
      ),
    ],
  );
}
