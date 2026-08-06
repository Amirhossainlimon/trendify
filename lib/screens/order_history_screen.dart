import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trendify/screens/%20order_details_screen.dart';

import '../controllers/order_controller.dart';



class OrderHistoryScreen extends StatelessWidget {

  const OrderHistoryScreen({super.key});


  @override
  Widget build(BuildContext context) {


    final controller = Get.find<OrderController>();


    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "My Orders",
        ),

        centerTitle: true,

      ),



      body: Obx(() {


        if(controller.orders.isEmpty){


          return const Center(


            child: Text(
              "No Orders Found",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),


          );


        }



        return ListView.builder(


          padding: const EdgeInsets.all(12),


          itemCount: controller.orders.length,


          itemBuilder: (context,index){


            final order = controller.orders[index];



            return Card(


              margin: const EdgeInsets.only(
                bottom:15,
              ),


              elevation:3,


              shape: RoundedRectangleBorder(

                borderRadius:
                BorderRadius.circular(15),

              ),



              child: InkWell(


                borderRadius:
                BorderRadius.circular(15),


                onTap:(){


                  Get.to(

                        ()=>OrderDetailsScreen(

                      order: order,

                    ),

                  );


                },



                child: Padding(


                  padding:
                  const EdgeInsets.all(15),



                  child: Column(



                    crossAxisAlignment:
                    CrossAxisAlignment.start,



                    children:[



                      Row(



                        children:[



                          const Icon(

                            Icons.shopping_bag,

                            color: Colors.green,

                          ),



                          const SizedBox(width:10),



                          Expanded(


                            child: Text(


                              "Order #${order.id}",


                              maxLines:1,


                              overflow:
                              TextOverflow.ellipsis,


                              style:
                              const TextStyle(


                                fontWeight:
                                FontWeight.bold,


                                fontSize:16,


                              ),


                            ),


                          ),



                        ],


                      ),





                      const SizedBox(height:15),





                      infoRow(
                        "Payment",
                        order.paymentMethod,
                      ),



                      infoRow(
                        "Amount",
                        "\$${order.amount}",
                      ),



                      infoRow(
                        "Phone",
                        order.phone,
                      ),



                      infoRow(
                        "Transaction",
                        order.transactionId,
                      ),



                      infoRow(

                        "Date",

                        "${order.date.day}/${order.date.month}/${order.date.year}",

                      ),




                    ],


                  ),



                ),


              ),


            );


          },



        );



      }),



    );


  }





  Widget infoRow(
      String title,
      String value,
      ){



    return Padding(


      padding:
      const EdgeInsets.only(bottom:8),



      child: Row(



        crossAxisAlignment:
        CrossAxisAlignment.start,



        children:[



          SizedBox(

            width:90,

            child: Text(

              title,

              style:
              const TextStyle(

                fontWeight:
                FontWeight.w600,

              ),

            ),

          ),




          Expanded(


            child: Text(


              value,


              maxLines:2,


              overflow:
              TextOverflow.ellipsis,


            ),


          )



        ],



      ),



    );



  }



}