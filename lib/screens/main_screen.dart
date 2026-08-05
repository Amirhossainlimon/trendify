import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/home_banner.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';
import 'profile_screen.dart';
import '../controllers/cart_controller.dart';
import '../controllers/wishlist_controller.dart';




class MainScreen extends StatefulWidget {


  const MainScreen({super.key});



  @override
  State<MainScreen> createState()=>_MainScreenState();



}





class _MainScreenState extends State<MainScreen>{



  int currentIndex=0;



  final pages=[


    const HomeScreen(),

    const CartScreen(),

    const WishlistScreen(),

    const ProfileScreen(),


  ];





  @override
  Widget build(BuildContext context){



    final cartController =
    Get.find<CartController>();



    final wishlistController =
    Get.find<WishlistController>();





    return Scaffold(



      body:

      pages[currentIndex],




      bottomNavigationBar:



      Obx(



            ()=>Container(



          decoration:

          BoxDecoration(



            color:

            Colors.white,



            boxShadow:[



              BoxShadow(



                color:

                Colors.grey.shade300,



                blurRadius:15,



                offset:

                const Offset(0,-5),



              ),



            ],



          ),




          child:

          BottomNavigationBar(



            currentIndex:

            currentIndex,



            onTap:(index){


              setState((){


                currentIndex=index;


              });


            },




            type:

            BottomNavigationBarType.fixed,




            backgroundColor:

            Colors.transparent,



            elevation:0,




            selectedItemColor:

            Colors.black,



            unselectedItemColor:

            Colors.grey,





            items:[






              BottomNavigationBarItem(



                icon:

                const Icon(

                  Icons.home_outlined,

                ),



                activeIcon:

                const Icon(

                  Icons.home,

                ),



                label:"Home",



              ),







              BottomNavigationBarItem(



                icon:

                Badge(



                  label:

                  Text(

                      "${cartController.cartItems.length}"

                  ),



                  child:

                  const Icon(

                    Icons.shopping_cart_outlined,

                  ),



                ),




                activeIcon:

                const Icon(

                  Icons.shopping_cart,

                ),



                label:"Cart",



              ),








              BottomNavigationBarItem(



                icon:

                Badge(



                  label:

                  Text(

                      "${wishlistController.wishlist.length}"

                  ),



                  child:

                  const Icon(

                    Icons.favorite_outline,

                  ),



                ),



                activeIcon:

                const Icon(

                  Icons.favorite,

                ),



                label:"Wishlist",



              ),







              BottomNavigationBarItem(



                icon:

                const Icon(

                  Icons.person_outline,

                ),



                activeIcon:

                const Icon(

                  Icons.person,

                ),



                label:"Profile",



              ),





            ],



          ),



        ),



      ),



    );



  }



}
