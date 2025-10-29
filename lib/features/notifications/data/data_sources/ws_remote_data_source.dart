import 'dart:async';
import 'dart:convert';
import 'package:nubepagos/features/notifications/data/models/push_message_model.dart';
import 'package:nubepagos/features/notifications/domain/entities/push_message.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';

abstract class WebSocketClient{
  Future<void> connect(String token);
  void disconnect();
  Stream<PushMessage> get messages;
  
}


class WebSocketClientImpl implements WebSocketClient{
  WebSocketChannel? _channel;
  final _controller = StreamController<PushMessage>.broadcast();
  Timer? _reconnectTimer;
  
  

  @override
  Future<void> connect(String token) async{
    String uri  = "${BaseUrl().wsBaseUrl}/api/notification/ws?token=$token";
    try{
       _channel = WebSocketChannel.connect(Uri.parse(uri));
       _channel!.stream.listen((data){
         var json = jsonDecode(data);
         PushMessageModel message = PushMessageModel.fromJson(json);
         _controller.add(message);
        
       },onDone: (){
        _reconnect(token);
       },onError: (error){
         print("Websocket error: $error");
         _reconnect(token);
       });
    }catch(e){
     print("Websocket connection error: $e");
    }
  }

  @override
  void disconnect() {
    _channel?.sink.close(status.normalClosure);
  }

  void _reconnect(String token){
    if(_reconnectTimer != null && _reconnectTimer!.isActive) return;

    _reconnectTimer = Timer(const Duration(seconds: 5),(){
      connect(token);
    });
  }

  @override
  Stream<PushMessage> get messages => _controller.stream;
}