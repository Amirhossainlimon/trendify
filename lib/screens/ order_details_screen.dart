import 'package:flutter/material.dart';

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



        centerTitle:true,



      ),







      body: Padding(



        padding:

        const EdgeInsets.all(20),





        child: Column(



          crossAxisAlignment:

          CrossAxisAlignment.start,



          children:[





            Center(



              child: Container(



                height:90,

                width:90,



                decoration:

                BoxDecoration(



                  color:

                  Colors.green.shade100,



                  shape:

                  BoxShape.circle,



                ),



                child:

                const Icon(



                  Icons.check_circle,



                  color:

                  Colors.green,



                  size:60,



                ),



              ),



            ),





            const SizedBox(height:25),





            const Center(



              child:Text(



                "Order Confirmed",



                style:

                TextStyle(



                  fontSize:24,



                  fontWeight:

                  FontWeight.bold,



                ),



              ),



            ),






            const SizedBox(height:30),






            orderInfo(

              "Order ID",

              order.id,

            ),





            orderInfo(

              "Payment Method",

              order.paymentMethod,

            ),





            orderInfo(

              "Phone",

              order.phone,

            ),





            orderInfo(

              "Transaction ID",

              order.transactionId,

            ),





            orderInfo(

              "Total Amount",

              "\$${order.amount}",

            ),





            orderInfo(

              "Order Date",

              "${order.date.day}/${order.date.month}/${order.date.year}",

            ),






            const Spacer(),







            SizedBox(



              width:

              double.infinity,



              height:55,



              child:

              ElevatedButton(



                onPressed:(){



                  Navigator.pop(context);



                },




                style:

                ElevatedButton.styleFrom(



                  backgroundColor:

                  Colors.black,



                ),





                child:

                const Text(



                  "Back To Orders",



                  style:

                  TextStyle(



                    color:

                    Colors.white,



                    fontSize:17,



                  ),



                ),



              ),



            )





          ],



        ),



      ),



    );



  }







  Widget orderInfo(

      String title,

      String value,

      ){



    return Container(



      margin:

      const EdgeInsets.only(

        bottom:15,

      ),




      padding:

      const EdgeInsets.all(15),




      decoration:

      BoxDecoration(



        color:

        Colors.grey.shade100,



        borderRadius:

        BorderRadius.circular(12),



      ),




      child:Row(



        mainAxisAlignment:

        MainAxisAlignment.spaceBetween,



        children:[



          Text(



            title,

            style:

            const TextStyle(

              fontWeight:

              FontWeight.w600,

            ),

          ),





          Flexible(



            child:Text(



              value,



              textAlign:

              TextAlign.right,



            ),



          )



        ],



      ),



    );



  }




}