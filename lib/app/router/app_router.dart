import 'package:go_router/go_router.dart';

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
      // GoRoute(
      //   path: AdminHomePlaceholderPage.routePath,
      //   name: AdminHomePlaceholderPage.routeName,
      //   builder: (context, state) => const AdminHomePlaceholderPage(),
      // ),
      // GoRoute(
      //   path: DoctorHomePlaceholderPage.routePath,
      //   name: DoctorHomePlaceholderPage.routeName,
      //   builder: (context, state) => const DoctorHomePlaceholderPage(),
      // ),
    ],
  );
}
