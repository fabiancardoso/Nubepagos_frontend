
class PushMessage {
  final String? title;
  final String? body;
  final Map<String, dynamic> data;
  final bool? isRead;
  final String? timeAgo;
  final DateTime? date;
  PushMessage({this.title, this.body, this.data = const {},this.isRead,this.timeAgo,this.date});
}