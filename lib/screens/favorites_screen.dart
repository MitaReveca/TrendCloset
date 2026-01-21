import 'package:flutter/material.dart';
import 'package:hello_world1/screens/login.dart';
import 'package:hello_world1/screens/login.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! < 0) { // Проверяем свайп вверх
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Login()),
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFEFF9E9),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'images/GRUP.png', // Замените на корректный путь к логотипу
                height: 350,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
