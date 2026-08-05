import 'package:get/get.dart';
import '../../screens/main_screen.dart';
import '../../screens/splash_screen.dart';
import '../../screens/home_screen.dart';
import '../../controllers/order_controller.dart';
import '../../controllers/user_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/cart_controller.dart';

import 'app_routes.dart';
import '../../controllers/wishlist_controller.dart';



class AppPages {


  static final routes = [



    GetPage(

      name: AppRoutes.splash,

      page: ()=> const SplashScreen(),

    ),



    GetPage(

      name: AppRoutes.home,

  page: ()=> const MainScreen(),


      binding: BindingsBuilder((){
        Get.lazyPut<WishlistController>(

              ()=>WishlistController(),

        );


        Get.lazyPut<ProductController>(

              ()=> ProductController(),

        );

        Get.lazyPut<OrderController>(

              ()=>OrderController(),

        );


        Get.lazyPut<CartController>(

              ()=> CartController(),

        );

        Get.lazyPut<UserController>(

              ()=>UserController(),

        );


      }),


    ),



  ];



}