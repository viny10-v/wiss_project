import 'package:flutter/material.dart';
import '../services/auth_services.dart';

class AuthController {
  final AuthService _authService = AuthService();
  
  // Contrôleurs pour récupérer le texte des champs
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Fonction de connexion
  void handleLogin(BuildContext context) async {
    String email = emailController.text;
    String pass = passwordController.text;

    if (email.isNotEmpty && pass.isNotEmpty) {
      bool success = await _authService.login(email, pass);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Connexion réussie !"), backgroundColor: Colors.green),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Identifiants incorrects"), backgroundColor: Colors.red),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
    }
  }
}