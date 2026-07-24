import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../api/exercises_api.dart';
import '../../core/dio_client.dart';
import '../../providers/workouts_provider.dart';
import '../../widgets/workouts/collection_card.dart';
import '../../widgets/workouts/workout_card.dart';
import '../../widgets/workouts/workout_thumbnail.dart';
import '../mock_data.dart';

final workoutCardComponent = WidgetbookComponent(
  name: 'WorkoutCard',
  useCases: [
    WidgetbookUseCase(
      name: 'Default',
      builder: (context) {
        return ChangeNotifierProvider(
          create: (_) => WorkoutsProvider(ExercisesApi(createDio())),
          child: const SizedBox(
            height: 360,
            child: Center(
              child: WorkoutCard(item: WidgetbookMockData.workout),
            ),
          ),
        );
      },
    ),
  ],
);

final workoutThumbnailComponent = WidgetbookComponent(
  name: 'WorkoutThumbnail',
  useCases: [
    WidgetbookUseCase(
      name: 'Default',
      builder: (context) {
        return const Center(
          child: WorkoutThumbnail(item: WidgetbookMockData.workout),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Large',
      builder: (context) {
        return const Center(
          child: WorkoutThumbnail(
            item: WidgetbookMockData.workout,
            width: 120,
            height: 120,
            borderRadius: 16,
          ),
        );
      },
    ),
  ],
);

final collectionCardComponent = WidgetbookComponent(
  name: 'CollectionCard',
  useCases: [
    WidgetbookUseCase(
      name: 'Default',
      builder: (context) {
        return const Center(
          child: CollectionCard(item: WidgetbookMockData.collection),
        );
      },
    ),
  ],
);
