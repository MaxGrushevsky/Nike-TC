import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../data/mock/activity_mock_data.dart';

@RoutePage()
class ActivityFilterPage extends StatelessWidget {
  const ActivityFilterPage({
    super.key,
    required this.selectedFilter,
  });

  final String selectedFilter;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select'),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: ActivityMockData.filterOptions.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final option = ActivityMockData.filterOptions[index];
          final isSelected = option == selectedFilter;

          return ListTile(
            title: Text(option),
            trailing: isSelected
                ? const Icon(Icons.check, color: Colors.black)
                : null,
            onTap: () => context.router.maybePop(option),
          );
        },
      ),
    );
  }
}
