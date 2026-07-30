import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide ChangeNotifierProvider;
import 'package:provider/provider.dart';

import 'api/exercises_api.dart';
import 'app_router.dart';
import 'core/dio_client.dart';
import 'core/firebase_bootstrap.dart';
import 'core/webview_bootstrap.dart';
import 'navigation/app_route_observer.dart';
import 'providers/workouts_provider.dart';
import 'redux/app_state.dart';
import 'redux/store.dart';

final AppRouteObserver appRouteObserver = AppRouteObserver();
final FirebaseAnalytics firebaseAnalytics = FirebaseAnalytics.instance;
final AppRouter appRouter = AppRouter();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ensureWebViewPlatform();
  await bootstrapFirebase();

  final store = createAppStore();

  runApp(
    ProviderScope(
      child: StoreProvider<AppState>(
        store: store,
        child: ChangeNotifierProvider(
          create: (_) =>
              WorkoutsProvider(ExercisesApi(createDio()))..loadWorkouts(),
          child: const MainApp(),
        ),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(
        textTheme: Typography.blackMountainView.apply(fontFamily: 'Oswald'),
        primaryTextTheme: Typography.blackMountainView.apply(
          fontFamily: 'Oswald',
        ),
      ),
      routerConfig: appRouter.config(
        navigatorObservers: () => [
          appRouteObserver,
          FirebaseAnalyticsObserver(analytics: firebaseAnalytics),
        ],
      ),
    );
  }
}
