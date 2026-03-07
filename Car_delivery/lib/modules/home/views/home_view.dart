import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../auth/views/login_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Deliveries"),
        backgroundColor: const Color.fromARGB(255, 35, 143, 194),

        
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.offAll(() => const LoginView());
          },
        ),
      ),

      body: Column(
        children: [
          
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(10),

              children: [
                statusCard("Approved", Colors.green),
                statusCard("Pending", Colors.blue),
                statusCard("En cours", Colors.red),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// DELIVERY LIST
          Expanded(
            child: Obx(() {
              final list =
                  controller.deliveries[controller.selectedType.value]!;

              return ListView.builder(
                itemCount: list.length,

                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),

                    child: ListTile(
                      leading: const Icon(Icons.inventory_2, size: 30),

                      title: Text(list[index]),

                      subtitle: Text(controller.selectedType.value),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget statusCard(String title, Color color) {
    return GestureDetector(
      onTap: () {
        controller.selectedType.value = title;
      },

      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),

        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),

        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
