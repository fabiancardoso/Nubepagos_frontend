


import 'package:nubepagos/core/responses/notification_respose.dart';
import 'package:nubepagos/features/notifications/data/data_sources/notifications_remote_data_source.dart';
import 'package:nubepagos/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository{
  NotificationsRemoteDataSource dataSource;
  NotificationRepositoryImpl(this.dataSource);

  @override
  Future<NotificationResponse> fetchAll(String token)async {
     return await dataSource.fetchAll(token);
  }

  @override
  Future<int> markLastSeen(String token) async{
    return await dataSource.markLastSeen(token);
  }
}