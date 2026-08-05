import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controllers/wishlist_controller.dart';



class WishlistScreen extends StatelessWidget {


  const WishlistScreen({super.key});



  @override
  Widget build(BuildContext context){


    final controller =
    Get.find<WishlistController>();



    return Scaffold(


      appBar:AppBar(

        title:
        const Text("Wishlist"),

      ),



      body:Obx(()=>


      controller.wishlist.isEmpty

          ?

      const Center(

        child:
        Text(
            "No Wishlist Item"
        ),

      )



          :

      ListView.builder(


        itemCount:
        controller.wishlist.length,



        itemBuilder:(context,index){


          final product =
          controller.wishlist[index];



          return ListTile(


            leading:
            Image.network(

              product.image,

              width:50,

            ),



            title:
            Text(

              product.title,

              maxLines:1,

              overflow:
              TextOverflow.ellipsis,

            ),



            subtitle:
            Text(

              "\$${product.price}",

            ),



            trailing:
            IconButton(

              icon:
              const Icon(
                  Icons.delete
              ),


              onPressed:(){


                controller.removeFromWishlist(product);


              },


            ),



          );



        },



      )



      ),



    );



  }



}
