import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'homescreen.dart';  // Подключите нужный экран
import 'login.dart';  // Подключите экран логина
import 'verifyemail.dart';  // Подключите экран верификации

class Wrapper extends StatefulWidget {
  @override
  WrapperState createState() => WrapperState();
}

class WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasData) {
            // Если пользователь авторизован, проверяем, верифицирован ли email
            if (snapshot.data!.emailVerified) {
              return HomePage(fullName: "");  // Экран для авторизованных пользователей
            } else {
              return Verify();  // Экран для верификации email
            }
          } else {
            return Login();  // Экран для незарегистрированных пользователей
          }
        },
      ),
    );
  }
}
