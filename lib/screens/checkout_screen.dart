import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controllers/cart_controller.dart';
import 'payment_screen.dart';



class CheckoutScreen extends StatelessWidget {


  const CheckoutScreen({super.key});



  @override
  Widget build(BuildContext context){



    final cartController =
    Get.find<CartController>();



    return Scaffold(



      appBar:AppBar(


        title:const Text(

          "Checkout",

        ),


      ),






      body:Padding(


        padding:const EdgeInsets.all(16),




        child:Column(




          crossAxisAlignment:

          CrossAxisAlignment.start,





          children:[





            const Text(


              "Order Summary",


              style:TextStyle(


                fontSize:24,


                fontWeight:FontWeight.bold,


              ),


            ),






            const SizedBox(height:20),







            Expanded(



              child:ListView.builder(



                itemCount:

                cartController.cartItems.length,




                itemBuilder:(context,index){





                  final item =

                  cartController.cartItems[index];






                  return Card(



                    child:ListTile(



                      title:Text(



                        item.product.title,


                        maxLines:1,


                        overflow:TextOverflow.ellipsis,


                      ),





                      trailing:Text(


                        "\$${item.totalPrice}",


                      ),




                    ),




                  );




                },



              ),



            ),






            Row(



              mainAxisAlignment:

              MainAxisAlignment.spaceBetween,





              children:[





                const Text(


                  "Total",


                  style:TextStyle(


                    fontSize:22,


                    fontWeight:FontWeight.bold,


                  ),


                ),






                Text(



                  "\$${cartController.totalAmount}",



                  style:const TextStyle(



                    fontSize:22,



                    fontWeight:FontWeight.bold,



                    color:Colors.green,



                  ),



                ),






              ],




            ),






            const SizedBox(height:20),






            SizedBox(



              width:double.infinity,



              height:55,






              child:ElevatedButton(




                onPressed:(){





                  Get.to(



                        ()=>PaymentScreen(



                      amount:

                      cartController.totalAmount,



                    ),



                  );





                },






                style:

                ElevatedButton.styleFrom(



                  backgroundColor:

                  Colors.black,



                ),






                child:const Text(



                  "Continue Payment",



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



}
