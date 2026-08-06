import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../core/routes/app_routes.dart';
import '../../services/auth_service.dart';



class SignupScreen extends StatefulWidget {


  const SignupScreen({super.key});



  @override
  State<SignupScreen> createState()=>_SignupScreenState();


}





class _SignupScreenState extends State<SignupScreen>{



  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();






  void signup(){



    AuthService.signup(


      name:nameController.text.trim(),


      email:emailController.text.trim(),


      password:passwordController.text.trim(),


    );





    Get.snackbar(

      "Success",

      "Account Created",

      snackPosition:SnackPosition.BOTTOM,

    );




    Get.offAllNamed(

        AppRoutes.home

    );



  }







  @override
  Widget build(BuildContext context){


    return Scaffold(



      appBar:AppBar(

        title:const Text("Signup"),

      ),





      body:Padding(


        padding:const EdgeInsets.all(25),



        child:Column(



          mainAxisAlignment:MainAxisAlignment.center,



          children:[




            TextField(

              controller:nameController,

              decoration:const InputDecoration(

                labelText:"Name",

                prefixIcon:Icon(Icons.person),

                border:OutlineInputBorder(),

              ),

            ),




            const SizedBox(height:15),





            TextField(

              controller:emailController,

              decoration:const InputDecoration(

                labelText:"Email",

                prefixIcon:Icon(Icons.email),

                border:OutlineInputBorder(),

              ),

            ),




            const SizedBox(height:15),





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



                onPressed:signup,



                style:ElevatedButton.styleFrom(

                  backgroundColor:Colors.black,

                ),



                child:const Text(

                  "Create Account",

                  style:TextStyle(

                    color:Colors.white,

                    fontSize:18,

                  ),

                ),



              ),

            ),





          ],


        ),


      ),


    );



  }



}