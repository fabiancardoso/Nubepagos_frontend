
import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/notification_respose.dart';
import 'package:nubepagos/core/utils/json_to_generic_list/convert_json_to_generic_list.dart';
import 'package:nubepagos/features/notifications/data/models/push_message_model.dart';

abstract class NotificationsRemoteDataSource {
  Future<NotificationResponse> fetchAll(String token);
  Future<int> markLastSeen(String token);
}

class NotificationsRemoteDataSourceImpl implements NotificationsRemoteDataSource{

  @override
  Future<NotificationResponse> fetchAll(String token) async{
    try{
      BaseUrl baseUrl = BaseUrl();
      baseUrl.addToHeader("Authorization", "Bearer $token");
      var response = await baseUrl.get("/api/notification/all");
      if(response.statusCode == 200){
        print(response.body);
        return NotificationResponse(responseCode: 200,
         notifications: fromJsonList(response.bodyBytes, PushMessageModel.fromJson)
        );
      }

      return NotificationResponse(responseCode: response.statusCode,failure: ServerFailure("Error! ${response.reasonPhrase}"));
    }catch(e){
       return NotificationResponse(responseCode: 0,failure: ServerFailure("Error! $e"));
    }
  }

  @override
  Future<int> markLastSeen(String token) async{
    try{
       BaseUrl baseUrl = BaseUrl();
       baseUrl.addToHeader("Authorization", "Bearer $token");
       var response = await baseUrl.post("/api/notification/last-seen", null);
       return response.statusCode;
    }catch(e){
      print("$e");
      return 0;
    }
  }
}

