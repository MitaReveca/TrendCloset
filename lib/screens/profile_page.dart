import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:image_picker/image_picker.dart';
import 'registration.dart';
import 'orders_page.dart';
import 'about.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _nameController = TextEditingController();
  XFile? _image;
  bool _isNameEditing = true; // Флаг для управления видимостью поля ввода

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = image;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 15),
            child: GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 82, // Увеличенный радиус для большего изображения
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: CircleAvatar(
                  radius: 80, // Увеличенный радиус для изображения
                  backgroundImage: _image != null
                      ? FileImage(File(_image!.path))
                      : AssetImage('images/profile.jpg') as ImageProvider,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0), // Отступы по бокам
            child: Column(
              children: [
                // Если флаг _isNameEditing true, показываем поле ввода
                _isNameEditing
                    ? TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Enter your name",
                    border: OutlineInputBorder(), // Рамка для поля ввода
                  ),
                  onSubmitted: (text) {
                    setState(() {
                      _isNameEditing = false; // Скрываем поле ввода при нажатии Enter
                    });
                  },
                )
                    : const SizedBox.shrink(), // Если _isNameEditing false, не показываем поле ввода

                const SizedBox(height: 20),

                // Показываем имя, если поле ввода скрыто
                !_isNameEditing
                    ? Text(
                  _nameController.text.isEmpty ? "Your Name" : _nameController.text,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold, // Сделаем текст жирным
                    fontSize: 20, // Увеличим размер шрифта
                  ),
                )
                    : const SizedBox.shrink(), // Если поле ввода отображается, не показываем имя
              ],
            ),
          ),
          const SizedBox(height: 25),
          ListTile(
            title: const Text("My orders"),
            leading: const Icon(IconlyLight.bag),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OrdersPage(),
                  ));
            },
          ),
          ListTile(
            title: const Text("About us"),
            leading: const Icon(IconlyLight.bag),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutPage(),
                  ));
            },
          ),
          ListTile(
            title: const Text("Logout"),
            leading: const Icon(IconlyLight.logout),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Registration"),
            leading: const Icon(IconlyLight.bag),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Registration(),
                  ));
            },
          ),
        ],
      ),
    );
  }
}
