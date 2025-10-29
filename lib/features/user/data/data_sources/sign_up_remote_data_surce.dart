import 'package:nubepagos/core/responses/user_response.dart';


abstract class SignUpRemoteDataSurce {
  Future<UserResponse> signUp();
}

class SignUpRemoteDataSurceImpl implements SignUpRemoteDataSurce{
  @override
  Future<UserResponse> signUp() async{
    // TODO: implement signUp
    throw UnimplementedError();
  }
}