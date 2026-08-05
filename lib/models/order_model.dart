class OrderModel {


  final String id;

  final double totalAmount;

  final DateTime date;

  final String status;



  OrderModel({

    required this.id,

    required this.totalAmount,

    required this.date,

    this.status = "Pending",

  });



}
