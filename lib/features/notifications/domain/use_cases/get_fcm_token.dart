
import '../repositories/push_message_repository.dart';

class GetFcmTokenUseCase {
  final PushRepository repo;
  GetFcmTokenUseCase(this.repo);
  Future<String?> call() => repo.getFcmToken();
}