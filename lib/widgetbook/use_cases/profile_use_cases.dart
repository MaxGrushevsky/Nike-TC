import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../widgets/profile/avatar_picker_sheet.dart';

final avatarImageComponent = WidgetbookComponent(
  name: 'AvatarImage',
  useCases: [
    WidgetbookUseCase(
      name: 'Placeholder',
      builder: (context) {
        return Center(
          child: buildAvatarImage(
            avatarPath: null,
            radius: 56,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Small Placeholder',
      builder: (context) {
        return Center(
          child: buildAvatarImage(
            avatarPath: null,
            radius: 32,
            backgroundColor: Colors.grey.shade400,
          ),
        );
      },
    ),
  ],
);
