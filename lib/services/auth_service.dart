import 'package:hive_flutter/hive_flutter.dart';


class AuthService {


  static final box = Hive.box("userBox");



  static void signup({

    required String name,
    required String email,
    required String password,

  }){


    box.put("user", {

      "name": name,

      "email": email,

      "password": password,

    });



    box.put(
      "loggedIn",
      true,
    );


  }






  static bool login({

    required String email,

    required String password,

  }){


    final user = box.get("user");



    print("DATABASE USER: $user");

    print("LOGIN EMAIL: $email");

    print("LOGIN PASSWORD: $password");



    if(user != null){


      if(user["email"].toString().trim() ==
          email.trim()
          &&
          user["password"].toString().trim() ==
              password.trim()
      ){



        box.put(

          "loggedIn",

          true,

        );



        return true;


      }


    }



    return false;


  }






  static bool isLoggedIn(){


    return box.get(

      "loggedIn",

      defaultValue:false,

    );


  }






  static void logout(){


    box.put(

      "loggedIn",

      false,

    );


  }






  static Map? getUser(){


    return box.get("user");


  }



}