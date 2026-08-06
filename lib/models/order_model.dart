import 'package:hive/hive.dart';
part 'order_model.g.dart';




@HiveType(typeId: 1)
class OrderModel {



  @HiveField(0)
  final String id;



  @HiveField(1)
  final double amount;



  @HiveField(2)
  final String paymentMethod;



  @HiveField(3)
  final String phone;



  @HiveField(4)
  final String transactionId;



  @HiveField(5)
  final DateTime date;





  OrderModel({

    required this.id,

    required this.amount,

    required this.paymentMethod,

    required this.phone,

    required this.transactionId,

    required this.date,

  });



}