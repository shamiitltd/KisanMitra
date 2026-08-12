import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:kisan_mitra_frontend/features/home/screens/home_screen.dart';
import 'package:kisan_mitra_frontend/features/marketplace/screens/market_screen.dart';
import 'package:kisan_mitra_frontend/features/scans/screens/scan_screen.dart';
import 'package:kisan_mitra_frontend/features/community/screens/community_screen.dart';
import 'package:kisan_mitra_frontend/features/fintech/screens/fintech_screen.dart';
import 'package:kisan_mitra_frontend/features/settings/screens/settings_screen.dart';
import 'package:kisan_mitra_frontend/features/calendar/screens/calendar_screen.dart';
import 'package:kisan_mitra_frontend/features/farms/screens/soil_screen.dart';
import 'package:kisan_mitra_frontend/features/scans/screens/cult_screen.dart';
import 'package:kisan_mitra_frontend/features/farms/screens/farm_detail_screen.dart';
import 'package:kisan_mitra_frontend/features/marketplace/screens/product_detail_screen.dart';
import 'package:kisan_mitra_frontend/features/marketplace/screens/sell_screen.dart';
import 'package:kisan_mitra_frontend/features/scans/screens/insta_upload_screen.dart';
import 'package:kisan_mitra_frontend/features/library/screens/calculator_screen.dart';
import 'package:kisan_mitra_frontend/features/library/screens/library_screen.dart';
import 'package:kisan_mitra_frontend/features/scans/screens/ai_screen.dart';
import 'package:kisan_mitra_frontend/core/widgets/custom_bottom_nav.dart';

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
      GoRoute(
        path: '/calendar',
        builder: (context, state) => const CalendarScreen(),
      ),
      GoRoute(
        path: '/soil',
        builder: (context, state) => const SoilScreen(),
      ),
      GoRoute(
        path: '/cult',
        builder: (context, state) => const CultScreen(),
      ),
      GoRoute(
        path: '/farm-detail',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return FarmDetailScreen(farmData: extra);
        },
      ),
      GoRoute(
        path: '/product-detail',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return ProductDetailScreen(productData: extra);
        },
      ),
      GoRoute(
        path: '/sell',
        builder: (context, state) => const SellScreen(),
      ),
      GoRoute(
        path: '/insta-upload',
        builder: (context, state) => const InstaUploadScreen(),
      ),
      GoRoute(
        path: '/calculator',
        builder: (context, state) => const CalculatorScreen(),
      ),
      GoRoute(
        path: '/library',
        builder: (context, state) => const LibraryScreen(),
      ),
      GoRoute(
        path: '/ai',
        builder: (context, state) => const AiScreen(),
      ),
    ],
  );
});

