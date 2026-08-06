import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';


class UserController extends GetxController {


  Rx<UserModel?> user =
  Rx<UserModel?>(null);



  void logout(){


    AuthService.logout();

    user.value=null;


  }



}
