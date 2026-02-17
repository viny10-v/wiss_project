import 'package:flutter/material.dart';
import '../controllers/login_controller.dart';
import 'register_view.dart';

class LoginView extends StatefulWidget {
  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // On instancie le contrôleur
  final AuthController _controller = AuthController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            SizedBox(height: 80),
            // Logo (Assure-toi d'avoir ajouté l'image dans ton pubspec.yaml)
            Image.asset(
              'assets/images/logo_wissbuy.png', // Le chemin exact déclaré dans pubspec.yaml
              width: 150, // Ajuste la largeur selon tes préférences
              height: 100, 
              fit: BoxFit.contain,
            ),
            SizedBox(height: 20),
            
            Text(
              "TrackEase",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),

            // Champ Email
            TextField(
              controller: _controller.emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            SizedBox(height: 20),

            // Champ Mot de passe
            TextField(
              controller: _controller.passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Mot de passe",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            SizedBox(height: 30),

            // Bouton Se Connecter (Orange)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => _controller.handleLogin(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // Couleur orange demandée
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Se connecter", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            SizedBox(height: 15),

            // Bouton Créer un compte (Noir)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterView()),
                    );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black, // Couleur noire demandée
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Créer un compte", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
          ),
      ),
    );
  }
}