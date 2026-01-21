import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'wraper.dart';  // Подключите экран Wrapper для перехода

class Verify extends StatefulWidget {
  @override
  _VerifyState createState() => _VerifyState();
}

class _VerifyState extends State<Verify> {

  @override
  void initState() {
    super.initState();
    sendVerifyLink();
  }

  // Отправка ссылки для верификации на email пользователя
  sendVerifyLink() async {
    final user = FirebaseAuth.instance.currentUser!;
    try {
      await user.sendEmailVerification();
      Get.snackbar('Link Sent', 'A verification link has been sent to your email.',
          margin: EdgeInsets.all(30), snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', 'Failed to send verification link: $e',
          margin: EdgeInsets.all(30), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Перезагрузка текущего пользователя после клика по ссылке верификации
  reload() async {
    await FirebaseAuth.instance.currentUser!.reload();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && user.emailVerified) {
      Get.offAll(Wrapper());  // Переход в Wrapper для обновления состояния
    } else {
      Get.snackbar('Not Verified', 'Email is not verified yet.',
          margin: EdgeInsets.all(30), snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Email Verification')),
      body: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Center(
          child: Text(
            'Please check your email and click on the link provided to verify your email. Then, reload this page.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => reload(),  // Перезагрузка пользователя
        child: Icon(Icons.restart_alt_rounded),
      ),
    );
  }
}
