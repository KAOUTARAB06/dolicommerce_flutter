import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DropOffView extends StatelessWidget {
  const DropOffView({super.key});

  @override
  Widget build(BuildContext context) {

    final delivery = Get.arguments;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Drop Off"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.local_shipping,
                size: 80,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              Text(
                delivery["name"],
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Deliver to ${delivery["endPlace"]}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () {

                    Get.snackbar(
                      "Success",
                      "Delivery completed",
                      snackPosition: SnackPosition.BOTTOM,
                    );

                    Get.offAllNamed("/home");
                  },

                  child: const Text("Confirm Drop Off"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}