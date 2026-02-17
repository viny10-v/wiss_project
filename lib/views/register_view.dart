import 'package:flutter/material.dart';
import '../controllers/register_controller.dart';

class RegisterView extends StatefulWidget {
  @override
  _RegisterViewState createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final RegisterController _controller = RegisterController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            // Logo WissBuy
            Image.asset('assets/images/logo_wissbuy.png', width: 120),
            SizedBox(height: 20),
            Text("Bienvenue sur TrackEase", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),

            // Champs de saisie
            _buildTextField(_controller.nomController, "Nom", Icons.person),
            _buildTextField(_controller.prenomController, "Prénom", Icons.person_outline),
            _buildTextField(_controller.emailController, "Email", Icons.email),
            _buildTextField(_controller.phoneController, "Téléphone", Icons.phone),
            _buildTextField(_controller.passwordController, "Mot de passe", Icons.lock, isObscure: true),
            _buildTextField(_controller.confirmPasswordController, "Confirmer le mot de passe", Icons.lock_outline, isObscure: true),

            SizedBox(height: 30),

            // Bouton S'inscrire
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => _controller.handleRegister(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0D1B3E), // Bleu très foncé/Noir
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text("S'inscrire", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),

            // Lien de retour
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Déjà un compte ? Se connecter", style: TextStyle(color: Colors.black54)),
            ),
          ],
        ),
      ),
    );
  }

  // Widget réutilisable pour les champs de texte
  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isObscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}