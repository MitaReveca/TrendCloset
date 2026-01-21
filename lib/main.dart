import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';  // Import GetX package
import 'package:hello_world1/screens/login.dart';
import 'package:hello_world1/screens/personal_details_screen.dart';
import 'package:hello_world1/screens/favorites_screen.dart';
import 'package:hello_world1/screens/seeds.dart';
import 'package:hello_world1/screens/services_page.dart'; // Добавьте импорт ServicesPage
import 'package:hello_world1/screens/seedlings_page.dart'; // Добавьте импорты остальных страниц
import 'package:hello_world1/screens/machinery_page.dart';
import 'package:hello_world1/screens/hire_worker_page.dart';
import 'package:hello_world1/screens/cultivation_process_page.dart';
import 'package:hello_world1/screens/crop_disease_solution_page.dart';
import 'package:hello_world1/screens/weather_page.dart';

void main() async {
  // Убедитесь, что инициализация Firebase выполнена до запуска приложения
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(  // Use GetMaterialApp instead of MaterialApp
      title: "ECommerce Shopping",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFDB3022),
      ),
      initialRoute: '/', // Начальный маршрут
      routes: {
        '/': (context) => FavoritesScreen(), // Начальный экран
        '/services': (context) => const ServicesPage(), // Экран ServicesPage
        '/seedlings': (context) => const SeedlingsPage(),
        '/machinery': (context) => const MachineryPage(),
        '/hire_worker': (context) => const HireWorkerPage(),
        '/cultivation_process': (context) => const CultivationProcessPage(),
        '/crop_disease_solution': (context) => const CropDiseaseSolutionPage(),
        '/seeds': (context) => const SeedsPage(),
        '/personal_details': (context) => PersonalDetailsScreen(),
        // '/registration': (context) => const RegistrationScreen(),
      },
    );
  }
}
