import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:talker_flutter/talker_flutter.dart';

class AuthRepositoryImpl extends AuthRepository {
  
  AuthRepositoryImpl({required this.firebaseAuth});

  final FirebaseAuth firebaseAuth;

  Talker talker = GetIt.I<Talker>();

  @override
  Future<UserCredential> signIn(String username, String password) async {
    return await firebaseAuth.signInWithEmailAndPassword(
        email: username,
        password: password
    );
  }

  @override
  Future<UserCredential> register(String username, String password) async {
    return await firebaseAuth.createUserWithEmailAndPassword(
        email: username,
        password: password
    );
  }

  @override
  bool isAuthenticated() {
    return firebaseAuth.currentUser != null;
  }

  @override
  Future<void> signOut() async {
    return await firebaseAuth.signOut();
  }
}