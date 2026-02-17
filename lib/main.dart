import 'package:flutter/material.dart';
import 'views/login_view.dart'; // Importation de la nouvelle vue

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wiss Delivery Tracker',
      debugShowCheckedModeBanner: false, // Enlève la bannière "Debug" pour la soutenance
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: LoginView(), // C'est ici qu'on définit la page de démarrage
    );
  }
}