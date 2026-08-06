import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/routes/app_routes.dart';
import '../services/auth_service.dart';



class SplashScreen extends StatefulWidget {


  const SplashScreen({super.key});



  @override
  State<SplashScreen> createState()=>_SplashScreenState();


}







class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {



  late AnimationController controller;


  late Animation<double> scaleAnimation;


  late Animation<double> fadeAnimation;







  @override
  void initState(){


    super.initState();





    controller = AnimationController(


      vsync:this,


      duration:
      const Duration(seconds:2),


    );







    scaleAnimation = Tween<double>(


      begin:0.5,


      end:1,


    ).animate(



      CurvedAnimation(


        parent:controller,


        curve:Curves.easeOut,


      ),



    );







    fadeAnimation = Tween<double>(


      begin:0,


      end:1,


    ).animate(



      CurvedAnimation(


        parent:controller,


        curve:Curves.easeIn,


      ),



    );






    controller.forward();






    Future.delayed(


      const Duration(seconds:3),


          (){



        if(AuthService.isLoggedIn()){



          Get.offNamed(


              AppRoutes.home


          );



        }

        else{



          Get.offNamed(


              AppRoutes.login


          );



        }




      },


    );




  }







  @override
  void dispose(){


    controller.dispose();


    super.dispose();


  }









  @override
  Widget build(BuildContext context){



    return Scaffold(




      backgroundColor:


      Colors.black,







      body:

      Center(





        child:


        FadeTransition(





          opacity:


          fadeAnimation,






          child:


          ScaleTransition(





            scale:


            scaleAnimation,






            child:


            Column(





              mainAxisAlignment:


              MainAxisAlignment.center,






              children:[






                RichText(






                  text:


                  const TextSpan(






                    children:[







                      TextSpan(






                        text:"Trend",






                        style:


                        TextStyle(






                          fontSize:45,



                          fontWeight:


                          FontWeight.bold,



                          color:


                          Colors.white,






                        ),







                      ),







                      TextSpan(






                        text:"ify",






                        style:


                        TextStyle(






                          fontSize:45,



                          fontWeight:


                          FontWeight.bold,



                          color:


                          Colors.orange,






                        ),







                      ),







                    ],







                  ),







                ),










                SizedBox(height:20),










                Text(






                  "More Than Shopping",






                  style:


                  TextStyle(






                    color:


                    Colors.white70,



                    fontSize:16,






                  ),







                ),










                SizedBox(height:40),










                CircularProgressIndicator(






                  color:


                  Colors.orange,






                ),







              ],







            ),







          ),







        ),







      ),







    );




  }






}