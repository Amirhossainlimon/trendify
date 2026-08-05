import 'package:flutter/material.dart';



class CategoryItem extends StatelessWidget {


  final String title;

  final IconData icon;

  final VoidCallback onTap;



  const CategoryItem({

    super.key,

    required this.title,

    required this.icon,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context){


    return GestureDetector(


      onTap:onTap,



      child:Column(

        children:[



          CircleAvatar(

            radius:30,


            backgroundColor:
            Colors.black,



            child:Icon(

              icon,

              color:
              Colors.white,

            ),


          ),




          const SizedBox(height:8),




          Text(title),



        ],


      ),


    );


  }


}
