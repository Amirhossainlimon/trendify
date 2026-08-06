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



        title:

        const Text(

          "Profile",

        ),



      ),





      body:Padding(



        padding:

        const EdgeInsets.all(20),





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



              style:

              const TextStyle(



                fontSize:24,



                fontWeight:FontWeight.bold,



              ),



            ),







            const SizedBox(height:10),






            Text(



              user?["email"] ?? "",



            ),







            const SizedBox(height:30),








            // My Orders Button

            ListTile(



              shape:

              RoundedRectangleBorder(



                borderRadius:

                BorderRadius.circular(12),



              ),




              tileColor:

              Colors.grey.shade100,





              leading:

              const Icon(



                Icons.shopping_bag_outlined,



                size:30,



              ),






              title:

              const Text(



                "My Orders",



                style:

                TextStyle(



                  fontWeight:

                  FontWeight.bold,



                  fontSize:16,



                ),



              ),





              trailing:

              const Icon(



                Icons.arrow_forward_ios,



                size:18,



              ),





              onTap:(){



                Get.toNamed(



                  AppRoutes.orders,



                );



              },





            ),







            const SizedBox(height:20),








            SizedBox(



              width:

              double.infinity,



              height:50,





              child:ElevatedButton(



                onPressed:(){





                  AuthService.logout();





                  Get.offAllNamed(



                    AppRoutes.login,



                  );





                },





                style:

                ElevatedButton.styleFrom(



                  backgroundColor:

                  Colors.black,



                ),





                child:

                const Text(



                  "Logout",



                  style:

                  TextStyle(



                    color:

                    Colors.white,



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
