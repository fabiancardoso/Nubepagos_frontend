
import '../repositories/push_message_repository.dart';

class RequestPermissionUseCase {
  final PushRepository repo;
  RequestPermissionUseCase(this.repo);
  Future<bool> call() => repo.requestPermission();
}