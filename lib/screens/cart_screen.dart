import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import 'checkout_screen.dart';



class CartScreen extends StatelessWidget {


  const CartScreen({super.key});



  @override
  Widget build(BuildContext context) {


    final controller =
    Get.find<CartController>();



    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "My Cart",
        ),

      ),



      body: Obx(() {



        if(controller.cartItems.isEmpty){


          return const Center(

            child: Column(

              mainAxisAlignment:
              MainAxisAlignment.center,

              children:[


                Icon(

                  Icons.shopping_cart_outlined,

                  size:80,

                  color:Colors.grey,

                ),



                SizedBox(height:15),



                Column(

                    mainAxisAlignment:

                    MainAxisAlignment.center,

                    children:[



                      Icon(

                        Icons.shopping_bag_outlined,

                        size:100,

                        color:

                        Colors.grey,

                      ),



                      const SizedBox(height:20),



                      const Text(

                        "Your Cart is Empty",

                        style:

                        TextStyle(

                          fontSize:22,

                          fontWeight:

                          FontWeight.bold,

                        ),

                      ),



                      const SizedBox(height:10),



                      const Text(

                        "Add products and enjoy shopping",

                      )



                    ]

                )



              ],

            ),

          );


        }



        return Column(


          children:[



            Expanded(


              child:ListView.builder(


                itemCount:
                controller.cartItems.length,



                itemBuilder:(context,index){



                  final item =
                  controller.cartItems[index];



                  return Card(


                    margin:
                    const EdgeInsets.all(10),



                    child:ListTile(



                      leading:
                      Image.network(

                        item.product.image,

                        width:60,

                        fit:BoxFit.contain,

                      ),




                      title:
                      Text(

                        item.product.title,

                        maxLines:2,

                        overflow:
                        TextOverflow.ellipsis,

                      ),




                      subtitle:
                      Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,


                        children:[


                          Text(

                            "\$${item.totalPrice}",

                            style:
                            const TextStyle(

                              fontWeight:
                              FontWeight.bold,

                            ),

                          ),



                          Row(

                            children:[


                              IconButton(

                                onPressed:(){


                                  controller.decreaseQuantity(

                                      item.product

                                  );


                                },


                                icon:
                                const Icon(

                                    Icons.remove_circle_outline

                                ),

                              ),



                              Text(

                                "${item.quantity}",

                              ),



                              IconButton(

                                onPressed:(){


                                  controller.increaseQuantity(

                                      item.product

                                  );


                                },


                                icon:
                                const Icon(

                                    Icons.add_circle_outline

                                ),

                              ),



                            ],

                          )



                        ],

                      ),




                      trailing:
                      IconButton(

                        onPressed:(){


                          controller.removeFromCart(

                              item.product

                          );


                        },

                        icon:
                        const Icon(

                          Icons.delete,

                          color:Colors.red,

                        ),

                      ),




                    ),


                  );



                },


              ),


            ),




            Padding(

              padding:
              const EdgeInsets.all(16),


              child:Column(


                children:[



                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,


                    children:[


                      const Text(

                        "Total",

                        style:
                        TextStyle(

                          fontSize:22,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),



                      Text(

                        "\$${controller.totalAmount}",


                        style:
                        const TextStyle(

                          fontSize:22,

                          fontWeight:
                          FontWeight.bold,

                          color:Colors.green,

                        ),

                      ),


                    ],

                  ),




                  const SizedBox(height:15),




                  SizedBox(

                    width:
                    double.infinity,

                    height:55,


                    child:
                    ElevatedButton(

                      onPressed:(){


                        Get.to(

                              ()=>const CheckoutScreen(),

                        );


                      },


                      style:
                      ElevatedButton.styleFrom(

                        backgroundColor:
                        Colors.black,

                      ),



                      child:
                      const Text(

                        "Checkout",

                        style:
                        TextStyle(

                          color:
                          Colors.white,

                          fontSize:18,

                        ),

                      ),


                    ),

                  )


                ],


              ),


            )



          ],



        );


      }),



    );


  }


}
