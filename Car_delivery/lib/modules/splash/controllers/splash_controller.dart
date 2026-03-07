import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigate();
    });

  }

  Future<void> navigate() async {

    await Future.delayed(const Duration(seconds: 2));

    Get.offAllNamed(Routes.LOGIN);

  }

}