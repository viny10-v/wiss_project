class AuthService {
  // Simule une vérification de connexion
  Future<bool> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 2)); // Simule un temps d'attente
    if (email == "test@test.com" && password == "123456") {
      return true;
    }
    return false;
  }
  // Simulation d'inscription
  Future<bool> register(String nom, String email, String phone, String password) async {
    await Future.delayed(Duration(seconds: 2));
    // Ici on simulera l'insertion en base de données plus tard
    return true; 
  }

}