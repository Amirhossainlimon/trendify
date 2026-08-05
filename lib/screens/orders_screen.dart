import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controllers/order_controller.dart';



class OrdersScreen extends StatelessWidget {


  const OrdersScreen({super.key});



  @override
  Widget build(BuildContext context){


    final controller =
    Get.find<OrderController>();



    return Scaffold(


      appBar:AppBar(

        title:
        const Text(
            "My Orders"
        ),

      ),



      body:Obx(()=>


          ListView.builder(


            itemCount:
            controller.orders.length,


            itemBuilder:(context,index){


              final order =
              controller.orders[index];



              return Card(


                margin:
                const EdgeInsets.all(10),



                child:ListTile(


                  title:
                  Text(

                      "Order #${order.id}"

                  ),



                  subtitle:
                  Text(

                      order.status

                  ),



                  trailing:
                  Text(

                      "\$${order.totalAmount}"

                  ),



                ),


              );



            },



          )



      ),



    );



  }


}
