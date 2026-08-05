import 'package:get/get.dart';


import '../models/user_model.dart';



class UserController extends GetxController {



  Rx<UserModel> user =

      UserModel(

        name:"Amir",

        email:"amir@example.com",

        phone:"01700000000",

      ).obs;




  void updateUser({

    required String name,

    required String email,

    required String phone,

  }){


    user.value = UserModel(

      name:name,

      email:email,

      phone:phone,

    );



  }


}
