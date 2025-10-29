


import '../repositories/notification_repository.dart';

class MarkLastSeenUseCase {
  NotificationRepository repository;
  MarkLastSeenUseCase(this.repository);

  Future<int> call(String token)async{
    return await repository.markLastSeen(token);
  }
}