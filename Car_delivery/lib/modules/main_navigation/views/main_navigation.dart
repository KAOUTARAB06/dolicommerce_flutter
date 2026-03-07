import 'package:flutter/material.dart';
import '../../home/views/home_view.dart';
import '../../profile/views/profile_view.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int index = 0;

  final pages = [
    HomeView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        onTap: (value){
          setState(() {
            index = value;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: "Deliveries",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

        ],
      ),
    );
  }
}