import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../app_router.dart';

Future<bool> safePop<T>(BuildContext context, [T? result]) {
  return context.router.maybePop(result);
}

Future<void> safePopOrWelcome(BuildContext context) async {
  final didPop = await context.router.maybePop();
  if (didPop || !context.mounted) {
    return;
  }

  await context.router.replaceAll([const WelcomeRoute()]);
}
