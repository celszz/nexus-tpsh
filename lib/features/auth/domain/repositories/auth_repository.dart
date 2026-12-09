abstract class AuthRepository {
  Future<void> signIn();
  Future<void> signUp();
  Future<void> signOut();
  Stream<> authStateChanges();
}