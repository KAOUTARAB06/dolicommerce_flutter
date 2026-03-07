import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailView extends StatelessWidget {
  const OrderDetailView({super.key});

  @override
  Widget build(BuildContext context) {

    final delivery = Get.arguments;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Order Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// BOX NAME
            Text(
              delivery["name"],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            /// PICKUP
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.green),
              title: Text(delivery["startPlace"]),
              subtitle: const Text("Pickup location"),
            ),

            const Divider(),

            /// DESTINATION
            ListTile(
              leading: const Icon(Icons.flag, color: Colors.red),
              title: Text(delivery["endPlace"]),
              subtitle: const Text("Destination"),
            ),

            const Divider(),

            /// TIMES
            ListTile(
              leading: const Icon(Icons.access_time),
              title: Text("Start: ${delivery["startTime"]}"),
              subtitle: Text("End: ${delivery["endTime"]}"),
            ),

            const Spacer(),

            /// START DELIVERY BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {
                  Get.toNamed(
                    "/drop-off",
                    arguments: delivery,
                  );
                },

                child: const Text("Start Delivery"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}