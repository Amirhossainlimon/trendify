import 'package:get/get.dart';

import '../models/product_model.dart';
import '../services/wishlist_storage_service.dart';



class WishlistController extends GetxController {


  RxList<ProductModel> wishlist =
      <ProductModel>[].obs;



  @override
  void onInit(){

    loadWishlist();

    super.onInit();

  }



  void addToWishlist(ProductModel product){


    bool exists = wishlist.any(
            (item)=>item.id==product.id
    );


    if(!exists){

      wishlist.add(product);

      saveWishlist();


      Get.snackbar(
          "Wishlist",
          "Added to wishlist",
          snackPosition: SnackPosition.BOTTOM
      );


    }


  }



  void removeFromWishlist(ProductModel product){


    wishlist.removeWhere(
            (item)=>item.id==product.id
    );


    saveWishlist();


  }




  bool isWishlist(ProductModel product){


    return wishlist.any(
            (item)=>item.id==product.id
    );


  }




  void saveWishlist(){

    WishlistStorageService.saveWishlist(
        wishlist
    );

  }



  Future<void> loadWishlist() async {


    var data =
    await WishlistStorageService.getWishlist();


    wishlist.assignAll(data);


  }



}
