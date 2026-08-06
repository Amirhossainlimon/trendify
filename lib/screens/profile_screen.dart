import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../services/auth_service.dart';
import '../core/routes/app_routes.dart';



class ProfileScreen extends StatelessWidget {


  const ProfileScreen({super.key});



  @override
  Widget build(BuildContext context){



    final user = AuthService.getUser();




    return Scaffold(


      appBar:AppBar(

        title:const Text("Profile"),

      ),




      body:Padding(


        padding:const EdgeInsets.all(20),



        child:Column(



          children:[




            const CircleAvatar(

              radius:45,

              child:Icon(

                Icons.person,

                size:50,

              ),

            ),





            const SizedBox(height:20),





            Text(

              user?["name"] ?? "User",

              style:const TextStyle(

                fontSize:24,

                fontWeight:FontWeight.bold,

              ),

            ),





            const SizedBox(height:10),





            Text(

              user?["email"] ?? "",

            ),





            const SizedBox(height:40),






            SizedBox(

              width:double.infinity,

              height:50,



              child:ElevatedButton(



                onPressed:(){



                  AuthService.logout();



                  Get.offAllNamed(

                      AppRoutes.login

                  );



                },



                child:const Text(

                  "Logout",

                ),



              ),



            ),





          ],


        ),


      ),



    );



  }


}