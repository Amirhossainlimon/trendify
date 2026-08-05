import 'package:get/get.dart';

import '../models/cart_model.dart';
import '../models/product_model.dart';
import '../services/storage_service.dart';



class CartController extends GetxController {



  RxList<CartModel> cartItems = <CartModel>[].obs;



  @override
  void onInit(){

    loadCart();

    super.onInit();

  }




  void addToCart(ProductModel product){



    int index = cartItems.indexWhere(

            (item)=> item.product.id == product.id

    );



    if(index >= 0){


      cartItems[index].quantity++;


    }else{


      cartItems.add(

          CartModel(

              product: product

          )

      );


    }



    cartItems.refresh();


    saveCart();



    Get.snackbar(

        "Added",

        "Product added to cart",

        snackPosition: SnackPosition.BOTTOM

    );



  }






  void removeFromCart(ProductModel product){


    cartItems.removeWhere(

            (item)=>item.product.id == product.id

    );


    cartItems.refresh();

    saveCart();


  }






  void increaseQuantity(ProductModel product){



    int index = cartItems.indexWhere(

            (item)=>item.product.id == product.id

    );



    if(index != -1){


      cartItems[index].quantity++;


      cartItems.refresh();

      saveCart();


    }


  }






  void decreaseQuantity(ProductModel product){



    int index = cartItems.indexWhere(

            (item)=>item.product.id == product.id

    );



    if(index != -1){



      if(cartItems[index].quantity > 1){


        cartItems[index].quantity--;


      }



      cartItems.refresh();


      saveCart();



    }



  }







  double get totalAmount{


    double total = 0;



    for(var item in cartItems){


      total += item.totalPrice;


    }



    return total;


  }








  // Load Cart From Hive

  void loadCart(){



    var data = StorageService.getCart();



    if(data.isNotEmpty){


      cartItems.assignAll(data as Iterable<CartModel>);


    }



  }







  // Save Cart To Hive

  void saveCart(){



    StorageService.saveCart(

        cartItems

    );


  }





}