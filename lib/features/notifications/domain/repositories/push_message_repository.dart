import 'package:nubepagos/core/responses/response.dart';

import '../entities/push_message.dart';

abstract class PushRepository {
  Future<bool> requestPermission();           
  Future<String?> getFcmToken();
  Stream<PushMessage> onForegroundMessage();  
  Future<Response> saveFCMToken(String token,String fcmToken);
}