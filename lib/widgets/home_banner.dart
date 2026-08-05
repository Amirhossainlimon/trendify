import 'package:flutter/material.dart';


class HomeBanner extends StatelessWidget {


  const HomeBanner({super.key});



  @override
  Widget build(BuildContext context) {


    return Container(


      margin:

      const EdgeInsets.symmetric(
        horizontal:16,
      ),



      height:170,



      decoration:

      BoxDecoration(



        borderRadius:

        BorderRadius.circular(25),



        gradient:

        const LinearGradient(



          colors:[

            Colors.black,

            Colors.orange,

          ],



          begin:

          Alignment.topLeft,



          end:

          Alignment.bottomRight,



        ),



      ),




      child:

      Stack(



        children:[



          Positioned(
            right: -30,
            bottom: -30,
            child: Container(
              height: 140,
              width: 140,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white24,
              ),
            ),
          ),






          Padding(



            padding:

            const EdgeInsets.all(22),



            child:

            Column(



              crossAxisAlignment:

              CrossAxisAlignment.start,



              children:[




                const Text(



                  "Summer Collection",

                  style:

                  TextStyle(



                    color:

                    Colors.white,



                    fontSize:22,



                    fontWeight:

                    FontWeight.bold,



                  ),



                ),






                const SizedBox(height:8),






                const Text(



                  "Up to 50% OFF",

                  style:

                  TextStyle(



                    color:

                    Colors.white,



                    fontSize:18,



                  ),



                ),





                const Spacer(),






                ElevatedButton(



                  onPressed:(){},



                  style:

                  ElevatedButton.styleFrom(



                    backgroundColor:

                    Colors.white,



                    foregroundColor:

                    Colors.black,



                    shape:

                    RoundedRectangleBorder(



                      borderRadius:

                      BorderRadius.circular(20),



                    ),



                  ),



                  child:

                  const Text(

                    "Shop Now",

                  ),



                )





              ],



            ),



          )




        ],



      ),



    );


  }


}
