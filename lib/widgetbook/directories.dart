import 'package:widgetbook/widgetbook.dart';

import 'use_cases/auth_use_cases.dart';
import 'use_cases/inbox_use_cases.dart';
import 'use_cases/profile_use_cases.dart';
import 'use_cases/workouts_use_cases.dart';

/// Catalog of existing app widgets moved into Widgetbook stories.
final List<WidgetbookNode> widgetbookDirectories = [
  WidgetbookFolder(
    name: 'Auth',
    children: [
      authTextFieldComponent,
      passwordStrengthBarComponent,
      passwordFieldWithStrengthComponent,
    ],
  ),
  WidgetbookFolder(
    name: 'Inbox',
    children: [
      inboxMessageCardComponent,
      inboxPermissionsDialogComponent,
    ],
  ),
  WidgetbookFolder(
    name: 'Workouts',
    children: [
      workoutCardComponent,
      workoutThumbnailComponent,
      collectionCardComponent,
    ],
  ),
  WidgetbookFolder(
    name: 'Profile',
    children: [
      avatarImageComponent,
    ],
  ),
];
