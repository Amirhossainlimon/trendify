import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/order_model.dart';






class OrderController extends GetxController {



  RxList<OrderModel> orders = <OrderModel>[].obs;





  late Box orderBox;





  @override
  void onInit(){


    super.onInit();


    orderBox = Hive.box("orderBox");


    loadOrders();


  }







  void placeOrder({



    required double amount,


    required String method,


    required String phone,


    required String transactionId,



  }){





    final order = OrderModel(




      id:

      DateTime.now()

          .millisecondsSinceEpoch

          .toString(),




      amount: amount,




      paymentMethod: method,




      phone: phone,




      transactionId: transactionId,




      date: DateTime.now(),




    );







    orders.add(order);




    saveOrders();





  }








  void saveOrders(){





    orderBox.put(

      "orders",

      orders.toList(),

    );





  }








  void loadOrders(){





    final data = orderBox.get(

      "orders",

      defaultValue: [],

    );







    orders.assignAll(

      List<OrderModel>.from(data),

    );





  }








  void clearOrders(){


    orders.clear();


    orderBox.delete("orders");


  }






}
