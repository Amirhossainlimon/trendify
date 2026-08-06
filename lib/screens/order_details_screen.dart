import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/order_model.dart';



class OrderDetailsScreen extends StatelessWidget {


  final OrderModel order;



  const OrderDetailsScreen({

    super.key,

    required this.order,

  });





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "Order Details",
        ),

        centerTitle: true,

      ),





      body: Padding(


        padding: const EdgeInsets.all(20),


        child: Column(


          crossAxisAlignment: CrossAxisAlignment.start,


          children: [



            Center(


              child: Container(


                padding: const EdgeInsets.all(20),


                decoration: BoxDecoration(


                  color: Colors.green.withOpacity(0.1),


                  shape: BoxShape.circle,


                ),


                child: const Icon(


                  Icons.check_circle,


                  size: 80,


                  color: Colors.green,


                ),


              ),


            ),





            const SizedBox(height:30),





            const Text(


              "Payment Successful",


              style: TextStyle(


                fontSize:24,


                fontWeight:FontWeight.bold,


              ),


            ),





            const SizedBox(height:25),





            orderItem(

              "Order ID",

              order.id,

            ),





            orderItem(

              "Amount",

              "\$${order.amount}",

            ),





            orderItem(

              "Payment Method",

              order.paymentMethod,

            ),





            orderItem(

              "Phone",

              order.phone,

            ),





            orderItem(

              "Transaction ID",

              order.transactionId,

            ),





            orderItem(

              "Date",

              order.date.toString().substring(0,16),

            ),





            const Spacer(),





            SizedBox(


              width: double.infinity,


              height:55,



              child: ElevatedButton(


                onPressed:(){


                  Get.back();


                },


                style: ElevatedButton.styleFrom(


                  backgroundColor:Colors.black,


                ),



                child:const Text(


                  "Back",


                  style:TextStyle(


                    color:Colors.white,


                    fontSize:18,

                  ),

                ),


              ),

            )



          ],


        ),


      ),


    );


  }






  Widget orderItem(

      String title,

      String value,

      ){



    return Container(


      margin:const EdgeInsets.only(

        bottom:12,

      ),



      padding:const EdgeInsets.all(15),



      decoration:BoxDecoration(


        color:Colors.grey.shade100,


        borderRadius:BorderRadius.circular(12),


      ),



      child:Row(


        mainAxisAlignment:

        MainAxisAlignment.spaceBetween,



        children:[



          Text(

            title,

            style:const TextStyle(

              fontWeight:FontWeight.bold,

            ),

          ),




          Flexible(

            child:Text(

              value,

              textAlign:TextAlign.right,

            ),

          ),



        ],


      ),


    );


  }



}