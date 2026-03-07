import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> avatarAnimation;
  late Animation<double> cardAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    avatarAnimation = Tween<double>(begin: 0.6, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );

    cardAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeIn),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),

      body: AnimatedBuilder(
        animation: controller,

        builder: (context, child) {

          return Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

              
                Transform.scale(
                  scale: avatarAnimation.value,

                  child: const CircleAvatar(
                    radius: 55,
                    backgroundImage:
                        AssetImage("assets/logos/user.png"),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Karim",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Morocco Courier",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),

              
                Opacity(
                  opacity: cardAnimation.value,

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,

                    children: const [

                      _StatCard(
                        icon: Icons.local_shipping,
                        title: "Deliveries",
                        value: "128",
                      ),

                      _StatCard(
                        icon: Icons.star,
                        title: "Rating",
                        value: "4.8",
                      ),

                      _StatCard(
                        icon: Icons.timer,
                        title: "Years",
                        value: "3",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

              
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    children: [

                      ListTile(
                        leading: const Icon(Icons.settings),
                        title: const Text("Settings"),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {},
                      ),

                      const Divider(),

                      ListTile(
                        leading: const Icon(Icons.help),
                        title: const Text("Help"),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {},
                      ),

                      const Divider(),

                      ListTile(
                        leading: const Icon(Icons.logout),
                        title: const Text("Logout"),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

    
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blueAccent,
        currentIndex: 1,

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

          if (index == 0) {
            Get.offAllNamed("/home");
          }
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {

  final IconData icon;
  final String title;
  final String value;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 100,
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          )
        ],
      ),

      child: Column(
        children: [

          Icon(icon, color: Colors.blue),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}