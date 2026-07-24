import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../widgets/inbox/inbox_message_card.dart';
import '../../widgets/inbox/inbox_permissions_dialog.dart';
import '../mock_data.dart';

final inboxMessageCardComponent = WidgetbookComponent(
  name: 'InboxMessageCard',
  useCases: [
    WidgetbookUseCase(
      name: 'Default',
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: InboxMessageCard(
            message: WidgetbookMockData.inboxMessage,
            onTap: () {},
          ),
        );
      },
    ),
  ],
);

final inboxPermissionsDialogComponent = WidgetbookComponent(
  name: 'InboxPermissionsDialog',
  useCases: [
    WidgetbookUseCase(
      name: 'Dialog Content',
      builder: (context) {
        return const ColoredBox(
          color: Color(0x66000000),
          child: Center(child: InboxPermissionsDialog()),
        );
      },
    ),
  ],
);
