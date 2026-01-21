import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:hello_world1/screens/profile_page.dart';
import 'package:hello_world1/screens/services_page.dart';
import 'package:hello_world1/screens/weather_page.dart';
import 'cart_page.dart';
import 'explore_page.dart';

class HomePage extends StatefulWidget {
  final String fullName; // Поле для имени пользователя
  const HomePage({Key? key, required this.fullName}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final pages = [const ExplorePage(), const ServicesPage(), const CartPage(), const ProfilePage(), const WeatherPage()];
  int currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(),
      appBar: AppBar(
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi ${widget.fullName} 👋🏾", // Используем переданное имя
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              "Enjoy our services",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton.filledTonal(
              onPressed: () {},
              icon: badges.Badge(
                badgeContent: const Text(
                  '3',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                badgeStyle: const badges.BadgeStyle(
                  badgeColor: Colors.green,
                ),
                position: badges.BadgePosition.topEnd(top: -15, end: -12),
                child: const Icon(IconlyBroken.notification),
              ) ,
          ),
          )
        ],
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
          type: BottomNavigationBarType.fixed,
          items: [
        BottomNavigationBarItem(
            icon: Icon(IconlyLight.home),
            activeIcon: Icon(IconlyBold.home),
            label: "Home"),
        BottomNavigationBarItem(
            icon: Icon(IconlyLight.call),
            activeIcon: Icon(IconlyBold.call),
            label: "Services"),
        BottomNavigationBarItem(
            icon: Icon(IconlyLight.buy),
            activeIcon: Icon(IconlyBold.buy),
            label: "Cart"),
        BottomNavigationBarItem(
            icon: Icon(IconlyLight.profile),
            activeIcon: Icon(IconlyBold.profile),
            label: "Profile"),
        BottomNavigationBarItem(
            icon: Icon(IconlyLight.star),
            activeIcon: Icon(IconlyBold.star),
            label: "Weather"),
      ]
      ),
    );
  }
}
