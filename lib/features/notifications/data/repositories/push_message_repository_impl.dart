
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:nubepagos/core/responses/response.dart';

import '../../domain/entities/push_message.dart';
import '../../domain/repositories/push_message_repository.dart';
import '../data_sources/fcm_remote_data_source.dart';

class PushRepositoryImpl implements PushRepository {
  final FcmRemoteDataSource remote;
  PushRepositoryImpl(this.remote);

  @override
  Future<String?> getFcmToken() => remote.getToken();

  @override
  Stream<PushMessage> onForegroundMessage() => remote.onForegroundMessage();

  @override
  Future<bool> requestPermission() async {
    final settings = await remote.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
           settings.authorizationStatus == AuthorizationStatus.provisional;
  }
  @override
  Future<Response> saveFCMToken(String token, String fcmToken) {
    return remote.saveFCMToken(token, fcmToken);
  }
}