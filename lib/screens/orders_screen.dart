import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trendify/screens/%20order_details_screen.dart';

import '../controllers/order_controller.dart';
import 'order_details_screen.dart';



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

      ),





      body: Obx(() {



        if(controller.orders.isEmpty){



          return const Center(



            child: Column(



              mainAxisAlignment:
              MainAxisAlignment.center,



              children: [



                Icon(

                  Icons.shopping_bag_outlined,

                  size:80,

                  color:Colors.grey,

                ),





                SizedBox(height:20),





                Text(

                  "No Orders Found",

                  style:TextStyle(

                    fontSize:22,

                    fontWeight:FontWeight.bold,

                  ),

                ),





                SizedBox(height:10),





                Text(

                  "Your purchased items will appear here",

                )



              ],



            ),



          );



        }







        return ListView.builder(



          padding:

          const EdgeInsets.all(16),




          itemCount:

          controller.orders.length,






          itemBuilder:(context,index){





            final order =

            controller.orders[index];







            return Card(



              elevation:3,



              margin:

              const EdgeInsets.only(

                bottom:15,

              ),





              shape:

              RoundedRectangleBorder(



                borderRadius:

                BorderRadius.circular(15),



              ),





              child:ListTile(





                contentPadding:

                const EdgeInsets.all(15),







                leading:

                Container(



                  height:50,

                  width:50,



                  decoration:

                  BoxDecoration(



                    color:

                    Colors.green.shade100,



                    borderRadius:

                    BorderRadius.circular(12),



                  ),



                  child:

                  const Icon(



                    Icons.check_circle,



                    color:

                    Colors.green,



                  ),



                ),







                title:Text(



                  "Order #${order.id}",



                  style:

                  const TextStyle(



                    fontWeight:

                    FontWeight.bold,



                  ),



                ),







                subtitle:

                Column(



                  crossAxisAlignment:

                  CrossAxisAlignment.start,



                  children:[





                    const SizedBox(height:5),





                    Text(

                      "Payment: ${order.paymentMethod}",

                    ),





                    Text(

                      "Amount: \$${order.amount}",

                    ),





                    Text(

                      "Date: ${order.date.day}-${order.date.month}-${order.date.year}",

                    ),





                  ],



                ),







                trailing:

                const Icon(



                  Icons.arrow_forward_ios,

                  size:18,



                ),








                onTap:(){



                  Get.to(



                        ()=>OrderDetailsScreen(

                      order:order,

                    ),



                  );



                },





              ),




            );



          },





        );






      }),





    );



  }




}