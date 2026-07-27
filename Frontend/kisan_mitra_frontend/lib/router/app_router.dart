import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../screens/home_screen.dart';
import '../screens/market_screen.dart';
import '../screens/scan_screen.dart';
import '../screens/community_screen.dart';
import '../screens/fintech_screen.dart';
import '../screens/settings_screen.dart';
import '../widgets/custom_bottom_nav.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKeyHome = GlobalKey<NavigatorState>(debugLabel: 'shellHome');
final shellNavigatorKeyMarket = GlobalKey<NavigatorState>(debugLabel: 'shellMarket');
final shellNavigatorKeyScan = GlobalKey<NavigatorState>(debugLabel: 'shellScan');
final shellNavigatorKeyCommunity = GlobalKey<NavigatorState>(debugLabel: 'shellCommunity');
final shellNavigatorKeyFintech = GlobalKey<NavigatorState>(debugLabel: 'shellFintech');

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    navigatorKey: rootNavigatorKey,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return CustomBottomNav(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: shellNavigatorKeyHome,
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: shellNavigatorKeyMarket,
            routes: [
              GoRoute(
                path: '/market',
                builder: (context, state) => const MarketScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: shellNavigatorKeyScan,
            routes: [
              GoRoute(
                path: '/scan',
                builder: (context, state) => const ScanScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: shellNavigatorKeyCommunity,
            routes: [
              GoRoute(
                path: '/community',
                builder: (context, state) => const CommunityScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: shellNavigatorKeyFintech,
            routes: [
              GoRoute(
                path: '/fintech',
                builder: (context, state) => const FintechScreen(),
              ),
            ],
          ),
        ],
      ),
      // Standalone Routes
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
