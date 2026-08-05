import 'package:hive_flutter/hive_flutter.dart';


class StorageService {


  static final box =
  Hive.box("cartBox");



  static void saveCart(
      List cart
      ){

    box.put(
        "items",
        cart
    );


  }



  static List getCart(){


    return box.get(

        "items",

        defaultValue:[]

    );


  }



}
