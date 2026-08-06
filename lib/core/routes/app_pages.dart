import 'package:get/get.dart';


import '../../screens/main_screen.dart';
import '../../screens/splash_screen.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/auth/signup_screen.dart';


import '../../controllers/order_controller.dart';
import '../../controllers/user_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/wishlist_controller.dart';


import 'app_routes.dart';





class AppPages {


  static final routes = [






    GetPage(


      name: AppRoutes.splash,


      page: ()=> const SplashScreen(),


    ),







    GetPage(


      name: AppRoutes.login,


      page: ()=> const LoginScreen(),


    ),







    GetPage(


      name: AppRoutes.signup,


      page: ()=> const SignupScreen(),


    ),







    GetPage(


      name: AppRoutes.home,


      page: ()=> const MainScreen(),




      binding: BindingsBuilder((){



        Get.lazyPut<WishlistController>(


              ()=> WishlistController(),


        );





        Get.lazyPut<ProductController>(


              ()=> ProductController(),


        );





        Get.lazyPut<OrderController>(


              ()=> OrderController(),


        );





        Get.lazyPut<CartController>(


              ()=> CartController(),


        );





        Get.lazyPut<UserController>(


              ()=> UserController(),


        );





      }),



    ),






  ];



}
