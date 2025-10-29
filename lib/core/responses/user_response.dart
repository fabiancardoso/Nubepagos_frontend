import './response.dart';
import '../../features/user/data/models/user_model.dart';

class UserResponse extends Response{
  UserModel? user;
  UserResponse({this.user,super.failure ,required super.responseCode});
}