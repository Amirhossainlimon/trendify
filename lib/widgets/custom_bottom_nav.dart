import 'package:flutter/material.dart';
import 'package:get/get.dart';



class CustomBottomNav extends StatelessWidget {


  final int currentIndex;

  final Function(int) onTap;



  const CustomBottomNav({

    super.key,

    required this.currentIndex,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context) {


    final items = [

      Icons.home_outlined,

      Icons.favorite_border,

      Icons.shopping_cart_outlined,

      Icons.person_outline,

    ];



    final labels = [

      "Home",

      "Wishlist",

      "Cart",

      "Profile",

    ];




    return Container(


      margin:

      const EdgeInsets.only(

        left:16,

        right:16,

        bottom:15,

      ),



      height:75,



      decoration:

      BoxDecoration(



        color:

        Colors.black,



        borderRadius:

        BorderRadius.circular(35),




        boxShadow:[



          BoxShadow(



            color:

            Colors.black26,



            blurRadius:20,



            offset:

            const Offset(0,8),



          )



        ],



      ),



      child:

      Row(



        mainAxisAlignment:

        MainAxisAlignment.spaceAround,



        children:

        List.generate(items.length,(index){



          bool active =

              currentIndex == index;



          return GestureDetector(



            onTap:(){



              onTap(index);



            },



            child:

            AnimatedContainer(



              duration:

              const Duration(

                milliseconds:300,

              ),



              padding:

              EdgeInsets.symmetric(



                horizontal:

                active ? 18 : 12,



                vertical:

                10,



              ),



              decoration:

              BoxDecoration(



                color:

                active

                    ?

                Colors.orange

                    :

                Colors.transparent,



                borderRadius:

                BorderRadius.circular(25),



              ),




              child:

              Row(



                children:[



                  Icon(



                    items[index],



                    color:

                    Colors.white,



                    size:25,



                  ),




                  if(active)

                    const SizedBox(

                      width:6,

                    ),




                  if(active)

                    Text(



                      labels[index],



                      style:

                      const TextStyle(



                        color:

                        Colors.white,



                        fontWeight:

                        FontWeight.bold,



                        fontSize:13,



                      ),



                    )



                ],



              ),



            ),



          );



        }),



      ),



    );


  }


}
