import '../error/failures.dart';

class Response{
  Failure? failure;
  int responseCode;
  Response({this.failure,required this.responseCode});
}

