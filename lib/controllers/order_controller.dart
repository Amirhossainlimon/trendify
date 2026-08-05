import 'package:get/get.dart';

import '../models/order_model.dart';



class OrderController extends GetxController {



  RxList<OrderModel> orders =
      <OrderModel>[].obs;



  void placeOrder(double amount){



    orders.add(

        OrderModel(

          id:
          DateTime.now()
              .millisecondsSinceEpoch
              .toString(),

          totalAmount:
          amount,

          date:
          DateTime.now(),

        )

    );



    Get.snackbar(

      "Order Success",

      "Your order has been placed",

      snackPosition:
      SnackPosition.BOTTOM,

    );



  }





}
