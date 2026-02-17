import 'package:flutter/material.dart';
import '../services/auth_services.dart';

class RegisterController {
  final AuthService _authService = AuthService();

  // Contrôleurs pour les champs de saisie
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  void handleRegister(BuildContext context) async {
    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Les mots de passe ne correspondent pas !"), backgroundColor: Colors.red),
      );
      return;
    }

    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      bool success = await _authService.register(
        nomController.text, 
        emailController.text, 
        phoneController.text, 
        passwordController.text
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Compte créé avec succès !"), backgroundColor: Colors.green),
        );
        Navigator.pop(context); // Retourne à la page de connexion
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez remplir tous les champs obligatoires")),
      );
    }
  }
}