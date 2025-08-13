class AuthRepository {
  bool validateCredentials(String email, String password) {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[\W_]).{8,}$');

    return emailRegex.hasMatch(email) && passwordRegex.hasMatch(password);
  }
}
