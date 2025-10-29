

import 'package:nubepagos/core/responses/response.dart';

import '../repositories/push_message_repository.dart';

class SaveFcmTokenUseCase {
  final PushRepository repo;
  SaveFcmTokenUseCase(this.repo);
  Future<Response> call(String token,String fcmToken) => repo.saveFCMToken(token, fcmToken);
}