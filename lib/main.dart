import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';


import 'core/theme/app_theme.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';


import 'models/order_model.dart';





void main() async {


  WidgetsFlutterBinding.ensureInitialized();




  await Hive.initFlutter();





  // Register Adapter safely

  if(!Hive.isAdapterRegistered(0)){

    Hive.registerAdapter(
      OrderModelAdapter(),
    );

  }






  // Open Hive Boxes

  await Hive.openBox(
    "cartBox",
  );


  await Hive.openBox(
    "userBox",
  );


  await Hive.openBox(
    "orderBox",
  );






  runApp(

    const TrendifyApp(),

  );



}









class TrendifyApp extends StatelessWidget {


  const TrendifyApp({super.key});





  @override
  Widget build(BuildContext context) {



    return GetMaterialApp(



      debugShowCheckedModeBanner:false,



      title:"Trendify",




      theme:
      AppTheme.lightTheme,



      darkTheme:
      AppTheme.darkTheme,



      themeMode:
      ThemeMode.light,




      initialRoute:
      AppRoutes.splash,




      getPages:
      AppPages.routes,



    );


  }



}
