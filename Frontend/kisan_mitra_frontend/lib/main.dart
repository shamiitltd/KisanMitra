import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisan_mitra_frontend/core/router/app_router.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

void main() {
  runApp(
    const ProviderScope(
      child: KisanMitraApp(),
    ),
  );
}

class KisanMitraApp extends ConsumerWidget {
  const KisanMitraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Kisan Mitra',
      theme: AppTheme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
