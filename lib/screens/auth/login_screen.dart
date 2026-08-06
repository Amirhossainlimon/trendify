import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../core/routes/app_routes.dart';
import '../../services/auth_service.dart';



class LoginScreen extends StatefulWidget {


  const LoginScreen({super.key});



  @override
  State<LoginScreen> createState()=>_LoginScreenState();



}




class _LoginScreenState extends State<LoginScreen>{



  final emailController = TextEditingController();

  final passwordController = TextEditingController();






  void login(){


    bool result = AuthService.login(

      email: emailController.text.trim(),

      password: passwordController.text.trim(),

    );




    if(result){



      Get.snackbar(

        "Success",

        "Login Successfully",

        snackPosition:SnackPosition.BOTTOM,

      );



      Get.offAllNamed(

          AppRoutes.home

      );



    }

    else{


      Get.snackbar(

        "Failed",

        "Invalid Email or Password",

        snackPosition:SnackPosition.BOTTOM,

      );



    }



  }






  @override
  Widget build(BuildContext context){


    return Scaffold(



      backgroundColor:Colors.white,



      body:Padding(


        padding:const EdgeInsets.all(25),


        child:Center(



          child:SingleChildScrollView(



            child:Column(



              children:[




                const Text(

                  "Welcome Back",

                  style:TextStyle(

                    fontSize:32,

                    fontWeight:FontWeight.bold,

                  ),

                ),




                const SizedBox(height:40),





                TextField(

                  controller:emailController,

                  decoration:const InputDecoration(

                    labelText:"Email",

                    prefixIcon:Icon(Icons.email),

                    border:OutlineInputBorder(),

                  ),

                ),





                const SizedBox(height:20),





                TextField(

                  controller:passwordController,

                  obscureText:true,

                  decoration:const InputDecoration(

                    labelText:"Password",

                    prefixIcon:Icon(Icons.lock),

                    border:OutlineInputBorder(),

                  ),

                ),





                const SizedBox(height:30),





                SizedBox(

                  width:double.infinity,

                  height:55,


                  child:ElevatedButton(



                    onPressed:login,



                    style:ElevatedButton.styleFrom(

                      backgroundColor:Colors.black,

                    ),



                    child:const Text(

                      "Login",

                      style:TextStyle(

                        color:Colors.white,

                        fontSize:18,

                      ),

                    ),



                  ),

                ),





                const SizedBox(height:20),






                TextButton(


                  onPressed:(){


                    Get.toNamed(

                        AppRoutes.signup

                    );


                  },


                  child:const Text(

                    "Don't have account? Signup",

                  ),


                ),





              ],


            ),


          ),


        ),


      ),


    );



  }




}