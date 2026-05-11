class AuthService {
  static const String _validEmail = 'gabriel@medco.com';
  static const String _validPassword = 'gabrielhalomoan';

  Future<AuthResult> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (email.trim().toLowerCase() == _validEmail && password == _validPassword) {
      return AuthResult(
        success: true,
        userName: 'Gabriel Halomoan',
      );
    }

    return AuthResult(
      success: false,
      errorMessage: 'Invalid email or password',
    );
  }
}

class AuthResult {
  final bool success;
  final String? userName;
  final String? errorMessage;

  AuthResult({
    required this.success,
    this.userName,
    this.errorMessage,
  });
}
