import 'package:ecomerce_app/screens/home_screen.dart';
import 'package:ecomerce_app/screens/notification_screen.dart';
import 'package:ecomerce_app/screens/profile_screen.dart';
import 'package:ecomerce_app/screens/shop_screen.dart';
import 'package:flutter/material.dart';

class bottomNavigation extends StatefulWidget {
  const bottomNavigation({super.key});

  @override
  State<bottomNavigation> createState() => _bottomNavigationState();
}

class _bottomNavigationState extends State<bottomNavigation> {
   int _selectedIndex = 0;

   final List<Widget> _pages = [
    homeScreen(),
    ShopScreen(),
    notificationScreen(),
    profileScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home,color: Colors.black,),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromARGB(211, 0, 0, 0),
        unselectedItemColor: const Color.fromARGB(255, 139, 133, 133),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
