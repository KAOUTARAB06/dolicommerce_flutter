import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  RxnString selectedType = RxnString();

  final deliveries = {

    "Approved": [
      {
        "name": "Box 1",
        "startPlace": "Casablanca",
        "endPlace": "Rabat",
        "startTime": "10:00",
        "endTime": "13:00",
      },
      {
        "name": "Box 2",
        "startPlace": "Tanger",
        "endPlace": "Kenitra",
        "startTime": "09:30",
        "endTime": "12:00",
      },
      {
        "name": "Box 3",
        "startPlace": "Agadir",
        "endPlace": "Marrakech",
        "startTime": "11:00",
        "endTime": "15:00",
      },
            {
        "name": "Box 4",
        "startPlace": "Ifrane",
        "endPlace": "Agadir",
        "startTime": "8:00",
        "endTime": "18:30",
      },      {
        "name": "Box 5",
        "startPlace": "Laayoune",
        "endPlace": "Agadir",
        "startTime": "10:00",
        "endTime": "16:30",
      },
    ],

    "Pending": [
      {
        "name": "Box 6",
        "startPlace": "Casablanca",
        "endPlace": "Settat",
        "startTime": "10:15",
        "endTime": "11:30",
      },
      {
        "name": "Box 7",
        "startPlace": "Rabat",
        "endPlace": "Fes",
        "startTime": "12:00",
        "endTime": "16:00",
      },
        {
        "name": "Box 8",
        "startPlace": "Sela",
        "endPlace": "Fes",
        "startTime": "12:00",
        "endTime": "14:00",
      },
            {
        "name": "Box 9",
        "startPlace": "Tanja",
        "endPlace": "Fes",
        "startTime": "9:00",
        "endTime": "15:00",
      },
            {
        "name": "Box 10",
        "startPlace": "Tiznit",
        "endPlace": "Souira",
        "startTime": "10:00",
        "endTime": "13:00",
      },
    ],

    "In progress": [
      {
        "name": "Box 11",
        "startPlace": "Casablanca",
        "endPlace": "El Jadida",
        "startTime": "07:30",
        "endTime": "09:00",
      },
      {
        "name": "Box 12",
        "startPlace": "Rabat",
        "endPlace": "Casablanca",
        "startTime": "10:00",
        "endTime": "11:30",
      },
      {
        "name": "Box 13",
        "startPlace": "Rabat",
        "endPlace": "Agadir",
        "startTime": "10:00",
        "endTime": "17:30",
      },
        {
        "name": "Box 14",
        "startPlace": "Laayoune",
        "endPlace": "Agadir",
        "startTime": "10:00",
        "endTime": "16:30",
      },
      {
        "name": "Box 15",
        "startPlace": "Boujdour",
        "endPlace": "Agadir",
        "startTime": "8:00",
        "endTime": "17:30",
      },
            {
        "name": "Box 16",
        "startPlace": "Guelmim",
        "endPlace": "Agadir",
        "startTime": "10:00",
        "endTime": "13:30",
      },
    ]
  };


  Color getCardColor(String type) {
    switch (type) {
      case "Approved":
        return Colors.green.shade100;
      case "Pending":
        return Colors.blue.shade100;
      case "In progress":
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color getFilterColor(String title) {
    switch (title) {
      case "Approved":
        return Colors.green;
      case "Pending":
        return Colors.blue;
      case "In progress":
        return Colors.red;
      case "All":
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }


  double getProgress(String type) {
    switch (type) {
      case "Approved":
        return 1.0;
      case "Pending":
        return 0.4;
      case "In progress":
        return 0.7;
      default:
        return 0;
    }
  }

  int timeToMinutes(String time) {
    final parts = time.split(":");
    return int.parse(parts[0]) * 60 + int.parse(parts[1]);
  }


  List<Map<String, dynamic>> get filteredDeliveries {

    List<Map<String, dynamic>> result;

    if (selectedType.value == null) {

      result = deliveries.entries
          .expand((entry) => entry.value.map((e) {
                return {...e, "type": entry.key};
              }))
          .toList();

    } else {

      result = deliveries[selectedType.value]!
          .map((e) => {...e, "type": selectedType.value})
          .toList();
    }

    result.sort((a, b) =>
        timeToMinutes(a["startTime"])
            .compareTo(timeToMinutes(b["startTime"])));

    return result;
  }
}