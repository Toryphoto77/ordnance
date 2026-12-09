import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/legal/disclaimer_page.dart';
import '../core/theme/ord_theme.dart';
import 'router.dart';

class OrdnanceApp extends ConsumerWidget {
  const OrdnanceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accepted = ref.watch(disclaimerAcceptedProvider);
    final theme = buildOrdTheme(Brightness.dark);

    if (!accepted) {
      return MaterialApp(
        title: 'Ordnance',
        debugShowCheckedModeBanner: false,
        theme: theme,
        home: const DisclaimerPage(),
      );
    }

    return MaterialApp.router(
      title: 'Ordnance',
      debugShowCheckedModeBanner: false,
      theme: theme,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
