import 'package:get/get.dart';

import '../../modules/splash/views/splash_view.dart';
import '../../modules/auth/views/login_view.dart';
import '../../modules/home/views/home_view.dart';

import '../../modules/splash/bindings/splash_binding.dart';
import '../../modules/auth/bindings/login_binding.dart';
import '../../modules/home/bindings/home_binding.dart';


import '../../modules/order_details/views/order_detaille.dart';
import '../../modules/drop_off/views/drop_off_detailles.dart';
import '../../modules/profile/views/profile_view.dart';

import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),

    GetPage(name: Routes.HOME, page: () => HomeView(), binding: HomeBinding()),

    GetPage(name: "/order-detail", page: () => const OrderDetailView()),

    GetPage(name: "/drop-off", page: () => const DropOffView()),

    GetPage(name: "/profile", page: () => const ProfileView()),
  ];
}
