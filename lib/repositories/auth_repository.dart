class AuthRepository {
  // Simulate a network call
  Future<bool> login({required String email, required String password}) async {
    await Future.delayed(const Duration(seconds: 1));
    // For assignment: accept any credential that passes client validation
    return true;
  }
}
