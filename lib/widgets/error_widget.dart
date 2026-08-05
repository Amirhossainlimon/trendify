import 'package:flutter/material.dart';



class ErrorView extends StatelessWidget {



  final VoidCallback onRetry;



  const ErrorView({

    super.key,

    required this.onRetry,

  });





  @override
  Widget build(BuildContext context){



    return Center(



      child:Column(



        mainAxisAlignment:

        MainAxisAlignment.center,



        children:[




          const Icon(

            Icons.cloud_off,

            size:80,

            color:Colors.grey,

          ),



          const SizedBox(height:20),




          const Text(

            "No Internet Connection",

            style:

            TextStyle(

              fontSize:20,

              fontWeight:

              FontWeight.bold,

            ),

          ),




          const SizedBox(height:20),




          ElevatedButton(



            onPressed:onRetry,



            child:

            const Text(

                "Retry"

            ),

          )



        ],



      ),



    );



  }



}
