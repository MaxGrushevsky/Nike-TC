// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [ActivityDetailPage]
class ActivityDetailRoute extends PageRouteInfo<ActivityDetailRouteArgs> {
  ActivityDetailRoute({
    Key? key,
    required ActivityItem activity,
    List<PageRouteInfo>? children,
  }) : super(
         ActivityDetailRoute.name,
         args: ActivityDetailRouteArgs(key: key, activity: activity),
         initialChildren: children,
       );

  static const String name = 'ActivityDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActivityDetailRouteArgs>();
      return ActivityDetailPage(key: args.key, activity: args.activity);
    },
  );
}

class ActivityDetailRouteArgs {
  const ActivityDetailRouteArgs({this.key, required this.activity});

  final Key? key;

  final ActivityItem activity;

  @override
  String toString() {
    return 'ActivityDetailRouteArgs{key: $key, activity: $activity}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActivityDetailRouteArgs) return false;
    return key == other.key && activity == other.activity;
  }

  @override
  int get hashCode => key.hashCode ^ activity.hashCode;
}

/// generated route for
/// [ActivityFilterPage]
class ActivityFilterRoute extends PageRouteInfo<ActivityFilterRouteArgs> {
  ActivityFilterRoute({
    Key? key,
    required String selectedFilter,
    List<PageRouteInfo>? children,
  }) : super(
         ActivityFilterRoute.name,
         args: ActivityFilterRouteArgs(
           key: key,
           selectedFilter: selectedFilter,
         ),
         initialChildren: children,
       );

  static const String name = 'ActivityFilterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActivityFilterRouteArgs>();
      return ActivityFilterPage(
        key: args.key,
        selectedFilter: args.selectedFilter,
      );
    },
  );
}

class ActivityFilterRouteArgs {
  const ActivityFilterRouteArgs({this.key, required this.selectedFilter});

  final Key? key;

  final String selectedFilter;

  @override
  String toString() {
    return 'ActivityFilterRouteArgs{key: $key, selectedFilter: $selectedFilter}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActivityFilterRouteArgs) return false;
    return key == other.key && selectedFilter == other.selectedFilter;
  }

  @override
  int get hashCode => key.hashCode ^ selectedFilter.hashCode;
}

/// generated route for
/// [AddActivityPage]
class AddActivityRoute extends PageRouteInfo<void> {
  const AddActivityRoute({List<PageRouteInfo>? children})
    : super(AddActivityRoute.name, initialChildren: children);

  static const String name = 'AddActivityRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddActivityPage();
    },
  );
}

/// generated route for
/// [CalculatorPage]
class CalculatorRoute extends PageRouteInfo<void> {
  const CalculatorRoute({List<PageRouteInfo>? children})
    : super(CalculatorRoute.name, initialChildren: children);

  static const String name = 'CalculatorRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CalculatorPage();
    },
  );
}

/// generated route for
/// [EditProfilePage]
class EditProfileRoute extends PageRouteInfo<EditProfileRouteArgs> {
  EditProfileRoute({
    Key? key,
    required UserProfile profile,
    List<PageRouteInfo>? children,
  }) : super(
         EditProfileRoute.name,
         args: EditProfileRouteArgs(key: key, profile: profile),
         initialChildren: children,
       );

  static const String name = 'EditProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditProfileRouteArgs>();
      return EditProfilePage(key: args.key, profile: args.profile);
    },
  );
}

class EditProfileRouteArgs {
  const EditProfileRouteArgs({this.key, required this.profile});

  final Key? key;

  final UserProfile profile;

  @override
  String toString() {
    return 'EditProfileRouteArgs{key: $key, profile: $profile}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditProfileRouteArgs) return false;
    return key == other.key && profile == other.profile;
  }

  @override
  int get hashCode => key.hashCode ^ profile.hashCode;
}

/// generated route for
/// [FindFriendsPage]
class FindFriendsRoute extends PageRouteInfo<void> {
  const FindFriendsRoute({List<PageRouteInfo>? children})
    : super(FindFriendsRoute.name, initialChildren: children);

  static const String name = 'FindFriendsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FindFriendsPage();
    },
  );
}

/// generated route for
/// [FriendSearchDetailPage]
class FriendSearchDetailRoute
    extends PageRouteInfo<FriendSearchDetailRouteArgs> {
  FriendSearchDetailRoute({
    Key? key,
    required SearchableFriend friend,
    List<PageRouteInfo>? children,
  }) : super(
         FriendSearchDetailRoute.name,
         args: FriendSearchDetailRouteArgs(key: key, friend: friend),
         initialChildren: children,
       );

  static const String name = 'FriendSearchDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FriendSearchDetailRouteArgs>();
      return FriendSearchDetailPage(key: args.key, friend: args.friend);
    },
  );
}

class FriendSearchDetailRouteArgs {
  const FriendSearchDetailRouteArgs({this.key, required this.friend});

  final Key? key;

  final SearchableFriend friend;

  @override
  String toString() {
    return 'FriendSearchDetailRouteArgs{key: $key, friend: $friend}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FriendSearchDetailRouteArgs) return false;
    return key == other.key && friend == other.friend;
  }

  @override
  int get hashCode => key.hashCode ^ friend.hashCode;
}

/// generated route for
/// [FriendSearchPage]
class FriendSearchRoute extends PageRouteInfo<void> {
  const FriendSearchRoute({List<PageRouteInfo>? children})
    : super(FriendSearchRoute.name, initialChildren: children);

  static const String name = 'FriendSearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FriendSearchPage();
    },
  );
}

/// generated route for
/// [InboxDetailPage]
class InboxDetailRoute extends PageRouteInfo<InboxDetailRouteArgs> {
  InboxDetailRoute({
    Key? key,
    required InboxMessage message,
    List<PageRouteInfo>? children,
  }) : super(
         InboxDetailRoute.name,
         args: InboxDetailRouteArgs(key: key, message: message),
         initialChildren: children,
       );

  static const String name = 'InboxDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InboxDetailRouteArgs>();
      return InboxDetailPage(key: args.key, message: args.message);
    },
  );
}

class InboxDetailRouteArgs {
  const InboxDetailRouteArgs({this.key, required this.message});

  final Key? key;

  final InboxMessage message;

  @override
  String toString() {
    return 'InboxDetailRouteArgs{key: $key, message: $message}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InboxDetailRouteArgs) return false;
    return key == other.key && message == other.message;
  }

  @override
  int get hashCode => key.hashCode ^ message.hashCode;
}

/// generated route for
/// [JoinScreen]
class JoinRoute extends PageRouteInfo<void> {
  const JoinRoute({List<PageRouteInfo>? children})
    : super(JoinRoute.name, initialChildren: children);

  static const String name = 'JoinRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const JoinScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [MainTabPage]
class MainTabRoute extends PageRouteInfo<MainTabRouteArgs> {
  MainTabRoute({
    Key? key,
    int initialTab = MainTab.workoutsTabIndex,
    List<PageRouteInfo>? children,
  }) : super(
         MainTabRoute.name,
         args: MainTabRouteArgs(key: key, initialTab: initialTab),
         initialChildren: children,
       );

  static const String name = 'MainTabRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainTabRouteArgs>(
        orElse: () => const MainTabRouteArgs(),
      );
      return MainTabPage(key: args.key, initialTab: args.initialTab);
    },
  );
}

class MainTabRouteArgs {
  const MainTabRouteArgs({
    this.key,
    this.initialTab = MainTab.workoutsTabIndex,
  });

  final Key? key;

  final int initialTab;

  @override
  String toString() {
    return 'MainTabRouteArgs{key: $key, initialTab: $initialTab}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MainTabRouteArgs) return false;
    return key == other.key && initialTab == other.initialTab;
  }

  @override
  int get hashCode => key.hashCode ^ initialTab.hashCode;
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}

/// generated route for
/// [ProfilePassPage]
class ProfilePassRoute extends PageRouteInfo<void> {
  const ProfilePassRoute({List<PageRouteInfo>? children})
    : super(ProfilePassRoute.name, initialChildren: children);

  static const String name = 'ProfilePassRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePassPage();
    },
  );
}

/// generated route for
/// [SavedWorkoutsPage]
class SavedWorkoutsRoute extends PageRouteInfo<void> {
  const SavedWorkoutsRoute({List<PageRouteInfo>? children})
    : super(SavedWorkoutsRoute.name, initialChildren: children);

  static const String name = 'SavedWorkoutsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SavedWorkoutsPage();
    },
  );
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsPage();
    },
  );
}

/// generated route for
/// [WelcomeScreen]
class WelcomeRoute extends PageRouteInfo<void> {
  const WelcomeRoute({List<PageRouteInfo>? children})
    : super(WelcomeRoute.name, initialChildren: children);

  static const String name = 'WelcomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WelcomeScreen();
    },
  );
}
