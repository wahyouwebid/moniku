import 'package:go_router/go_router.dart';
import 'route_names.dart';
import '../../../features/splash/presentation/pages/splash_page.dart';
import '../../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../../features/home/presentation/pages/home_page.dart';
import '../../../features/transaction/presentation/pages/transaction_list_page.dart';
import '../../../features/transaction/presentation/pages/transaction_form_page.dart';
import '../../../features/savings/presentation/pages/savings_list_page.dart';
import '../../../features/savings/presentation/pages/savings_form_page.dart';
import '../../../features/notes/presentation/pages/notes_page.dart';
import '../../../features/settings/presentation/pages/settings_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return DashboardPage(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.home,
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.transaction,
              builder: (context, state) => const TransactionListPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.savings,
              builder: (context, state) => const SavingsListPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.notes,
              builder: (context, state) => const NotesPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteNames.settings,
              builder: (context, state) => const SettingsPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: RouteNames.addTransaction,
      builder: (context, state) => const TransactionFormPage(),
    ),
    GoRoute(
      path: RouteNames.editTransaction,
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');
        return TransactionFormPage(transactionId: id);
      },
    ),
    GoRoute(
      path: RouteNames.addSavings,
      builder: (context, state) => const SavingsFormPage(),
    ),
    GoRoute(
      path: RouteNames.editSavings,
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');
        return SavingsFormPage(goalId: id);
      },
    ),
  ],
);