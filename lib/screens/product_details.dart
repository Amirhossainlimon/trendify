import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../models/product_model.dart';
import '../controllers/cart_controller.dart';



class ProductDetails extends StatefulWidget {


  final ProductModel product;



  const ProductDetails({

    super.key,

    required this.product,

  });



  @override
  State<ProductDetails> createState()=>_ProductDetailsState();



}



class _ProductDetailsState extends State<ProductDetails>{



  final CartController cartController =
  Get.find<CartController>();



  String selectedSize="M";


  String selectedColor="Black";


  int quantity=1;




  List<String> sizes=[

    "S",

    "M",

    "L",

    "XL"

  ];



  List<String> colors=[

    "Black",

    "White",

    "Blue",

    "Red"

  ];





  @override
  Widget build(BuildContext context){



    return Scaffold(



      appBar:AppBar(

        title:
        const Text(
            "Product Details"
        ),

      ),





      body:SingleChildScrollView(



        child:Column(



          crossAxisAlignment:

          CrossAxisAlignment.start,



          children:[




            Hero(



              tag:

              widget.product.id,



              child:

              Container(



                height:350,


                padding:

                const EdgeInsets.all(25),



                width:

                double.infinity,



                child:

                Image.network(



                  widget.product.image,



                  fit:

                  BoxFit.contain,



                ),



              ),



            ),






            Padding(



              padding:

              const EdgeInsets.all(16),



              child:

              Column(



                crossAxisAlignment:

                CrossAxisAlignment.start,



                children:[




                  Text(



                    widget.product.title,



                    style:

                    const TextStyle(



                      fontSize:24,



                      fontWeight:

                      FontWeight.bold,



                    ),



                  ),





                  const SizedBox(height:10),





                  Row(



                    children:[



                      const Icon(

                        Icons.star,

                        color:

                        Colors.orange,

                      ),



                      Text(

                        " ${widget.product.rating}",

                      ),



                    ],



                  ),





                  const SizedBox(height:15),





                  Text(



                    "\$${widget.product.price}",



                    style:

                    const TextStyle(



                      fontSize:28,


                      fontWeight:

                      FontWeight.bold,


                      color:

                      Colors.green,


                    ),



                  ),





                  const SizedBox(height:25),






                  const Text(



                    "Select Size",



                    style:

                    TextStyle(



                      fontSize:18,


                      fontWeight:

                      FontWeight.bold,



                    ),



                  ),






                  Wrap(



                    spacing:10,



                    children:

                    sizes.map((size){



                      return ChoiceChip(



                        label:

                        Text(size),



                        selected:

                        selectedSize==size,



                        onSelected:(value){



                          setState((){


                            selectedSize=size;


                          });



                        },



                      );



                    }).toList(),



                  ),





                  const SizedBox(height:20),





                  const Text(



                    "Select Color",



                    style:

                    TextStyle(



                      fontSize:18,


                      fontWeight:

                      FontWeight.bold,



                    ),



                  ),





                  Wrap(



                    spacing:10,



                    children:

                    colors.map((color){



                      return ChoiceChip(



                        label:

                        Text(color),



                        selected:

                        selectedColor==color,



                        onSelected:(value){



                          setState((){


                            selectedColor=color;


                          });



                        },



                      );



                    }).toList(),



                  ),






                  const SizedBox(height:25),





                  Row(



                    mainAxisAlignment:

                    MainAxisAlignment.spaceBetween,



                    children:[




                      const Text(



                        "Quantity",



                        style:

                        TextStyle(

                          fontSize:18,

                          fontWeight:

                          FontWeight.bold,

                        ),

                      ),





                      Row(



                        children:[



                          IconButton(

                            onPressed:(){



                              if(quantity>1){

                                setState((){

                                  quantity--;

                                });

                              }



                            },


                            icon:

                            const Icon(

                                Icons.remove_circle_outline

                            ),


                          ),





                          Text(

                            "$quantity",

                            style:

                            const TextStyle(

                              fontSize:18,

                            ),

                          ),





                          IconButton(

                            onPressed:(){



                              setState((){

                                quantity++;

                              });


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





                  const SizedBox(height:30),






                  SizedBox(



                    width:

                    double.infinity,


                    height:55,



                    child:

                    ElevatedButton(



                      onPressed:(){



                        for(int i=0;i<quantity;i++){



                          cartController.addToCart(

                              widget.product

                          );



                        }



                      },



                      style:

                      ElevatedButton.styleFrom(



                        backgroundColor:

                        Colors.black,



                      ),



                      child:

                      const Text(



                        "Add To Cart",



                        style:

                        TextStyle(

                          color:

                          Colors.white,

                          fontSize:18,

                        ),

                      ),



                    ),



                  ),






                  const SizedBox(height:15),





                  SizedBox(



                    width:

                    double.infinity,


                    height:55,



                    child:

                    OutlinedButton(



                      onPressed:(){



                      },




                      child:

                      const Text(

                        "Buy Now",

                        style:

                        TextStyle(

                          fontSize:18,

                        ),

                      ),



                    ),



                  ),




                ],



              ),



            ),




          ],



        ),



      ),



    );



  }



}
