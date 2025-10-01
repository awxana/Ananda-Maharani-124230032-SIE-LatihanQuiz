import 'package:flutter/material.dart';
import 'login.dart';
import 'home.dart'; 

void main() {
  runApp(const LatKuisApp());
}

class LatKuisApp extends StatelessWidget {
  const LatKuisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const Login(),
        '/home': (context) {
          final username = ModalRoute.of(context)!.settings.arguments as String;
          return Home(username: username);
        },
      },
    );
  }
}
