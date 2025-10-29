

import '../../../../core/responses/notification_respose.dart';

abstract class NotificationRepository {
  Future<NotificationResponse> fetchAll(String token);
  Future<int> markLastSeen(String token);
}