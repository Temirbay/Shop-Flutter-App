import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<UserCredential> signIn(String username, String password);
  Future<UserCredential> register(String username, String password);
  Future<void> signOut();
  bool isAuthenticated();
}