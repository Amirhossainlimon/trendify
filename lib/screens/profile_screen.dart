import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controllers/user_controller.dart';



class ProfileScreen extends StatelessWidget {


  const ProfileScreen({super.key});



  @override
  Widget build(BuildContext context){



    final controller =
    Get.find<UserController>();



    return Scaffold(


      appBar:AppBar(

        title:
        const Text(
            "Profile"
        ),

      ),




      body:Obx(()=>Padding(


        padding:
        const EdgeInsets.all(20),



        child:Column(


          children:[



            const CircleAvatar(

              radius:50,

              child:
              Icon(

                Icons.person,

                size:50,

              ),

            ),



            const SizedBox(height:20),




            Text(

              controller.user.value.name,


              style:
              const TextStyle(

                fontSize:24,

                fontWeight:
                FontWeight.bold,

              ),


            ),




            const SizedBox(height:10),




            Text(

              controller.user.value.email,

            ),



            Text(

              controller.user.value.phone,

            ),




            const SizedBox(height:30),





            SizedBox(

              width:
              double.infinity,


              height:50,

              child:
              ElevatedButton(



                onPressed:(){


                  showDialog(

                    context:context,


                    builder:(context){



                      TextEditingController name =
                      TextEditingController(

                          text:
                          controller.user.value.name

                      );



                      TextEditingController email =
                      TextEditingController(

                          text:
                          controller.user.value.email

                      );



                      TextEditingController phone =
                      TextEditingController(

                          text:
                          controller.user.value.phone

                      );



                      return AlertDialog(



                        title:
                        const Text(
                            "Edit Profile"
                        ),



                        content:
                        Column(

                          mainAxisSize:
                          MainAxisSize.min,


                          children:[


                            TextField(

                              controller:name,

                              decoration:
                              const InputDecoration(

                                  labelText:"Name"

                              ),

                            ),


                            TextField(

                              controller:email,

                              decoration:
                              const InputDecoration(

                                  labelText:"Email"

                              ),

                            ),


                            TextField(

                              controller:phone,

                              decoration:
                              const InputDecoration(

                                  labelText:"Phone"

                              ),

                            ),


                          ],


                        ),



                        actions:[



                          TextButton(

                            onPressed:(){



                              controller.updateUser(

                                name:name.text,

                                email:email.text,

                                phone:phone.text,

                              );



                              Get.back();


                            },


                            child:
                            const Text(
                                "Save"
                            ),

                          )



                        ],


                      );



                    },

                  );


                },



                child:
                const Text(
                    "Edit Profile"
                ),


              ),


            ),



          ],



        ),



      )),



    );



  }


}
