import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {

    final filters = ["All", "Approved", "Pending", "In progress"];

    return Scaffold(

      appBar: AppBar(
        title: const Text("Deliveries"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      
      body: Column(
        children: [

        
          SizedBox(
            height: 50,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,

              itemBuilder: (context, index) {

                String title = filters[index];

                return Obx(() {

                  bool isSelected =
                      controller.selectedType.value == title ||
                      (title == "All" &&
                          controller.selectedType.value == null);

                  return GestureDetector(

                    onTap: () {

                      if (title == "All") {
                        controller.selectedType.value = null;
                      } else {
                        controller.selectedType.value = title;
                      }
                    },

                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),

                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),

                      decoration: BoxDecoration(

                        color: isSelected
                            ? controller.getFilterColor(title)
                            : Colors.grey.shade200,

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Center(
                        child: Text(
                          title,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),

          
          Expanded(
            child: Obx(() {

              final deliveries = controller.filteredDeliveries;

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: deliveries.length,

                itemBuilder: (context, index) {

                  final delivery = deliveries[index];
                  final type = delivery["type"];

                  return GestureDetector(

                    onTap: () {
                      Get.toNamed(
                        "/order-detail",
                        arguments: delivery,
                      );
                    },

                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(

                        color: controller.getCardColor(type),

                        borderRadius: BorderRadius.circular(15),

                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                          )
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                        
                          Text(
                            delivery["name"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                        
                          Row(
                            children: [

                              const Icon(Icons.location_on,
                                  color: Colors.green),

                              const SizedBox(width: 6),

                              Text(delivery["startPlace"]),
                            ],
                          ),

                          const SizedBox(height: 6),

                        
                          Row(
                            children: [

                              const Icon(Icons.flag,
                                  color: Colors.red),

                              const SizedBox(width: 6),

                              Text(delivery["endPlace"]),
                            ],
                          ),

                          const SizedBox(height: 10),

                          
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,

                            children: [

                              Text(
                                "Start: ${delivery["startTime"]}",
                              ),

                              Text(
                                "End: ${delivery["endTime"]}",
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          LinearProgressIndicator(
                            value:
                                controller.getProgress(type),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),

      
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blueAccent,
        currentIndex: 0,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],

        onTap: (index) {

          if (index == 1) {
            Get.toNamed("/profile");
          }
        },
      ),
    );
  }
}