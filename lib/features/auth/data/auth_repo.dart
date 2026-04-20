abstract class AuthRepo {
  Future<void> signIn(String email, String password);
  Future<void> signUp(String email, String password);
  Future<void> signOut();
  Future<bool> isLoggedIn();
}
