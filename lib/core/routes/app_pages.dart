import 'package:get/get.dart';
import 'package:trendify/screens/auth/login_screen.dart';
import 'package:trendify/screens/auth/signup_screen.dart';


// Screens
import '../../screens/main_screen.dart';
import '../../screens/splash_screen.dart';
import '../../screens/order_history_screen.dart';

// Controllers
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








    // LOGIN


    GetPage(


      name: AppRoutes.login,


      page: ()=> const LoginScreen(),


    ),








    // SIGNUP


    GetPage(


      name: AppRoutes.signup,


      page: ()=> const SignupScreen(),


    ),









    // HOME


    GetPage(


      name: AppRoutes.home,


      page: ()=> const MainScreen(),



      binding: BindingsBuilder((){





        Get.lazyPut<ProductController>(


              ()=> ProductController(),


        );








        Get.lazyPut<CartController>(


              ()=> CartController(),


        );








        Get.lazyPut<WishlistController>(


              ()=> WishlistController(),


        );








        Get.lazyPut<OrderController>(


              ()=> OrderController(),


        );








        Get.lazyPut<UserController>(


              ()=> UserController(),


        );






      }),



    ),










    // ORDER HISTORY


    GetPage(


      name: AppRoutes.orders,


      page: ()=> const OrderHistoryScreen(),



      binding: BindingsBuilder((){





        if(!Get.isRegistered<OrderController>()){


          Get.put(

            OrderController(),

          );


        }






      }),



    ),







  ];



}