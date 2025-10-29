

import 'package:nubepagos/features/user/domain/entities/user.dart';

class Transaction {
  final int id;
  final double amount;
  final DateTime date;
  final String timeAgo;
  final String type;
  final User originUser;
  final User recipientUser;
  Transaction({required this.id, required this.amount,required this.timeAgo ,required this.date,required this.type,required this.originUser,required this.recipientUser});
}