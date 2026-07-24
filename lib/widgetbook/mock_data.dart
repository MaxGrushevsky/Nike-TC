import '../models/inbox_message.dart';
import '../models/workout_item.dart';

abstract final class WidgetbookMockData {
  WidgetbookMockData._();

  static const workout = WorkoutItem(
    id: 'story-workout-1',
    title: 'Upper Body Strength',
    subtitle: '30 min · Intermediate',
    imageAsset: 'assets/images/login_background.jpg',
  );

  static const collection = CollectionItem(
    id: 'story-collection-1',
    title: 'Biceps Focus',
    workoutCount: 8,
    imageAsset: 'assets/images/login_background_2.jpg',
  );

  static final inboxMessage = InboxMessage(
    id: 'story-inbox-1',
    title: 'New Member Rewards',
    description:
        'Unlock exclusive workouts and member-only challenges this week.',
    receivedAt: DateTime(2026, 7, 10, 14, 30),
    imageAsset: 'assets/images/nike_logo.png',
    url: 'https://www.nike.com',
  );
}
