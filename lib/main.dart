import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';


import 'core/theme/app_theme.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';



void main() async {


  WidgetsFlutterBinding.ensureInitialized();



  // Initialize Hive

  await Hive.initFlutter();



  // Open Boxes

  await Hive.openBox("cartBox");

  await Hive.openBox("userBox");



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
