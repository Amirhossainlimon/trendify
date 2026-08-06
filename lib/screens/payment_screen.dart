import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controllers/cart_controller.dart';
import '../controllers/order_controller.dart';





class PaymentScreen extends StatefulWidget {


  final double amount;



  const PaymentScreen({

    super.key,

    required this.amount,

  });





  @override
  State<PaymentScreen> createState()=>_PaymentScreenState();



}






class _PaymentScreenState extends State<PaymentScreen>{



  String selectedMethod = "bKash";



  final phoneController = TextEditingController();


  final transactionController = TextEditingController();






  void confirmPayment(){





    if(phoneController.text.isEmpty ||

        transactionController.text.isEmpty){



      Get.snackbar(


        "Error",


        "Please fill all information",


        snackPosition: SnackPosition.BOTTOM,


      );


      return;


    }







    final orderController =

    Get.find<OrderController>();




    final cartController =

    Get.find<CartController>();







    orderController.placeOrder(



      amount: widget.amount,



      method: selectedMethod,



      phone: phoneController.text,



      transactionId: transactionController.text,



    );







    cartController.cartItems.clear();







    Get.snackbar(



      "Success",



      "Order placed successfully",



      snackPosition:SnackPosition.BOTTOM,



    );






    Get.offAllNamed("/home");





  }









  Widget paymentCard(



      String name,

      String image,



      ){





    bool selected = selectedMethod == name;





    return Expanded(



      child:GestureDetector(



        onTap:(){



          setState((){



            selectedMethod=name;



          });



        },





        child:Container(



          padding:

          const EdgeInsets.all(15),





          decoration:

          BoxDecoration(



            border:Border.all(



              color:selected

                  ? Colors.black

                  : Colors.grey,



              width:2,



            ),





            borderRadius:

            BorderRadius.circular(15),



          ),





          child:Column(



            children:[



              Image.asset(



                image,



                height:50,



              ),





              const SizedBox(height:10),





              Text(



                name,



                style:const TextStyle(



                  fontWeight:FontWeight.bold,



                ),



              )



            ],



          ),



        ),



      ),



    );




  }









  @override
  Widget build(BuildContext context){



    return Scaffold(



      appBar:AppBar(



        title:const Text(



          "Payment",



        ),



      ),





      body:Padding(



        padding:

        const EdgeInsets.all(20),





        child:Column(



          crossAxisAlignment:

          CrossAxisAlignment.start,





          children:[





            const Text(



              "Choose Payment Method",



              style:TextStyle(



                fontSize:22,



                fontWeight:FontWeight.bold,



              ),



            ),






            const SizedBox(height:20),






            Row(



              children:[



                paymentCard(



                    "bKash",



                    "assets/payment/bkash.png"



                ),





                const SizedBox(width:15),






                paymentCard(



                    "Nagad",



                    "assets/payment/nagad.png"



                ),





              ],



            ),






            const SizedBox(height:30),







            Text(



              "Payable Amount: \$${widget.amount}",



              style:const TextStyle(



                fontSize:20,



                fontWeight:FontWeight.bold,



                color:Colors.green,



              ),



            ),






            const SizedBox(height:20),






            TextField(



              controller:phoneController,



              keyboardType:

              TextInputType.phone,



              decoration:

              InputDecoration(



                labelText:

                "$selectedMethod Number",



                prefixIcon:

                const Icon(Icons.phone),



                border:

                const OutlineInputBorder(),



              ),



            ),







            const SizedBox(height:20),






            TextField(



              controller:

              transactionController,



              decoration:

              const InputDecoration(



                labelText:"Transaction ID",



                prefixIcon:

                Icon(Icons.receipt_long),



                border:

                OutlineInputBorder(),



              ),



            ),







            const Spacer(),







            SizedBox(



              width:double.infinity,



              height:55,



              child:ElevatedButton(



                onPressed:confirmPayment,





                style:

                ElevatedButton.styleFrom(



                  backgroundColor:

                  Colors.black,



                ),





                child:

                const Text(



                  "Confirm Payment",



                  style:

                  TextStyle(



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









  @override
  void dispose(){



    phoneController.dispose();



    transactionController.dispose();



    super.dispose();



  }



}