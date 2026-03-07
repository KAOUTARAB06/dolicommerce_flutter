import 'package:get/get.dart';

class HomeController extends GetxController {

  var selectedType = "Approved".obs;

  final deliveries = {

    "Approved": [
      "Box 1",
      "Box 2",
      "Box 3",
      "Box 4",
      "Box 5",
    ],

    "Pending": [
      "Box 6",
      "Box 7",
      "Box 8",
      "Box 9",
      "Box 10",
    ],

    "En cours": [
      "Box 11",
      "Box 12",
      "Box 13",
      "Box 14",
      "Box 15",
    ]

  };

}