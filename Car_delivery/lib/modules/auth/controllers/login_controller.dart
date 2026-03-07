import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

class LoginController extends GetxController {

  void login(String url, String username, String password) {

    if (url.isNotEmpty && username.isNotEmpty && password.isNotEmpty) {

      Get.offNamed(Routes.HOME);

    } else {

      Get.snackbar(
        "Error",
        "Fill all fields",
      );

    }

  }

}