import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'models/activity_item.dart';
import 'models/inbox_message.dart';
import 'models/searchable_friend.dart';
import 'models/user_profile.dart';
import 'screens/activity/activity_detail_page.dart';
import 'screens/activity/activity_filter_page.dart';
import 'screens/activity/add_activity_page.dart';
import 'screens/calculator/calculator_page.dart';
import 'screens/inbox/inbox_detail_page.dart';
import 'screens/join.dart';
import 'screens/login.dart';
import 'screens/main_tab_page.dart';
import 'navigation/main_tab.dart';
import 'screens/profile/edit_profile_page.dart';
import 'screens/profile/find_friends_page.dart';
import 'screens/profile/friend_search_detail_page.dart';
import 'screens/profile/friend_search_page.dart';
import 'screens/profile/profile_page.dart';
import 'screens/profile/profile_pass_page.dart';
import 'screens/profile/settings_page.dart';
import 'screens/welcome.dart';
import 'screens/workouts/saved_workouts_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.custom(
        transitionsBuilder: TransitionsBuilders.slideLeft,
        duration: const Duration(milliseconds: 300),
      );

  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: WelcomeRoute.page, initial: true, path: '/'),
        AutoRoute(
          page: LoginRoute.page,
          path: '/login',
          fullscreenDialog: true,
        ),
        AutoRoute(
          page: JoinRoute.page,
          path: '/join',
          fullscreenDialog: true,
        ),
        AutoRoute(page: MainTabRoute.page, path: '/dashboard'),
        AutoRoute(page: SavedWorkoutsRoute.page, path: '/saved-workouts'),
        AutoRoute(page: InboxDetailRoute.page, path: '/inbox-detail'),
        AutoRoute(page: ActivityDetailRoute.page, path: '/activity-detail'),
        AutoRoute(
          page: ProfileRoute.page,
          path: '/profile',
          fullscreenDialog: true,
        ),
        AutoRoute(page: EditProfileRoute.page, path: '/edit-profile'),
        AutoRoute(page: ProfilePassRoute.page, path: '/profile-pass'),
        AutoRoute(page: SettingsRoute.page, path: '/settings'),
        AutoRoute(page: CalculatorRoute.page, path: '/calculator'),
        AutoRoute(page: FindFriendsRoute.page, path: '/find-friends'),
        AutoRoute(
          page: FriendSearchRoute.page,
          path: '/friend-search',
          fullscreenDialog: true,
        ),
        AutoRoute(
          page: FriendSearchDetailRoute.page,
          path: '/friend-search-detail',
        ),
        AutoRoute(
          page: AddActivityRoute.page,
          path: '/add-activity',
          fullscreenDialog: true,
        ),
        AutoRoute(
          page: ActivityFilterRoute.page,
          path: '/activity-filter',
          fullscreenDialog: true,
        ),
      ];
}
