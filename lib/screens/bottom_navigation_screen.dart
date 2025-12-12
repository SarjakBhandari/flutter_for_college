import 'package:flutter/material.dart';
import 'package:flutter_for_college/screens/bottom_screen/about_screen.dart';
import 'package:flutter_for_college/screens/bottom_screen/cart_screen.dart';
import 'package:flutter_for_college/screens/bottom_screen/home_screen.dart';
import 'package:flutter_for_college/screens/bottom_screen/profile_screen.dart';

class BottomNavigationScreen extends StatefulWidget {

  const BottomNavigationScreen({super.key});
  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int _selectedIndex=0;

  List<Widget> lstBottomScreen = [
    const HomeScreen(),
    const CartScreen(),
    const AboutScreen(),
    const ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(),
      body:lstBottomScreen[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.red,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
          items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home),
        label: "Home"
        ),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),
        label: "Cart"),
        BottomNavigationBarItem(icon: Icon(Icons.question_answer),
            label: "About"),
        BottomNavigationBarItem(icon: Icon(Icons.person),
            label: "Profile"),
      ],
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex= index;
          });
        },

      ),
    );
  }
}
