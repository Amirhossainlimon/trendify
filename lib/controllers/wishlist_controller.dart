import 'package:get/get.dart';

import '../models/product_model.dart';



class WishlistController extends GetxController {


  RxList<ProductModel> wishlist =
      <ProductModel>[].obs;



  void addToWishlist(ProductModel product){


    bool exists = wishlist.any(

            (item)=>item.id == product.id

    );



    if(!exists){

      wishlist.add(product);


      Get.snackbar(

          "Wishlist",

          "Added to wishlist",

          snackPosition:
          SnackPosition.BOTTOM

      );


    }



  }



  void removeFromWishlist(ProductModel product){


    wishlist.removeWhere(

            (item)=>item.id == product.id

    );


  }



  bool isWishlist(ProductModel product){


    return wishlist.any(

            (item)=>item.id == product.id

    );


  }



}