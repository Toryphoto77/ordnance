import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/armory/ammunition_page.dart';
import '../features/armory/armory_page.dart';
import '../features/armory/firearm_detail_page.dart';
import '../features/armory/firearm_edit_page.dart';
import '../features/backup/backup_page.dart';
import '../features/catalog/catalog_detail_page.dart';
import '../features/catalog/catalog_page.dart';
import '../features/legal/disclaimer_page.dart';
import '../features/range/range_page.dart';
import '../features/range/range_session_detail_page.dart';
import '../features/range/range_session_edit_page.dart';
import '../features/reloading/recipe_detail_page.dart';
import '../features/reloading/recipe_edit_page.dart';
import '../features/reloading/reloading_page.dart';
import '../features/settings/settings_page.dart';
import '../features/shell/home_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/armory',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => HomeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/armory', builder: (context, state) => const ArmoryPage()),
            GoRoute(
              path: '/armory/firearm/edit',
              builder: (context, state) => FirearmEditPage(
                firearm: state.extra is Firearm ? state.extra as Firearm : null,
                catalogGun: state.extra is CatalogGun ? state.extra as CatalogGun : null,
              ),
            ),
            GoRoute(
              path: '/armory/firearm/:id',
              builder: (context, state) => FirearmDetailPage(firearmId: state.pathParameters['id']!),
            ),
            GoRoute(path: '/armory/ammunition', builder: (context, state) => const AmmunitionPage()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/catalog', builder: (context, state) => const CatalogPage()),
            GoRoute(
              path: '/catalog/detail',
              builder: (context, state) => CatalogDetailPage(gun: state.extra as CatalogGun),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/range', builder: (context, state) => const RangePage()),
            GoRoute(
              path: '/range/session/edit',
              builder: (context, state) => RangeSessionEditPage(
                session: state.extra is RangeSession ? state.extra as RangeSession : null,
                initialFirearmId: state.uri.queryParameters['firearm'],
              ),
            ),
            GoRoute(
              path: '/range/session/:id',
              builder: (context, state) => RangeSessionDetailPage(sessionId: state.pathParameters['id']!),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/reloading', builder: (context, state) => const ReloadingPage()),
            GoRoute(
              path: '/reloading/recipe/edit',
              builder: (context, state) => RecipeEditPage(recipe: state.extra is UserRecipe ? state.extra as UserRecipe : null),
            ),
            GoRoute(
              path: '/reloading/recipe/:id',
              builder: (context, state) => RecipeDetailPage(recipeId: state.pathParameters['id']!),
            ),
          ]),
        ],
      ),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
      GoRoute(path: '/settings/disclaimer', builder: (context, state) => const DisclaimerPage(gate: false)),
      GoRoute(path: '/settings/backup', builder: (context, state) => const BackupPage()),
    ],
  );
});
