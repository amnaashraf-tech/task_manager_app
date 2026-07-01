import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';
import '../providers/firebase_provider.dart';

class AuthRepository {
  final FirebaseProvider _provider = FirebaseProvider.instance;

  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential =
        await _provider.auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = UserModel(
      uid: credential.user!.uid,
      name: name,
      email: email,
     
      createdAt: Timestamp.now(),
    );

    await _provider.usersCollection
        .doc(credential.user!.uid)
        .set(user.toMap());

    return credential;
  }

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _provider.auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> logout() async {
    await _provider.auth.signOut();
  }

  Future<void> forgotPassword(String email) async {
    await _provider.auth.sendPasswordResetEmail(
      email: email,
    );
  }

  User? getCurrentUser() {
    return _provider.currentUser;
  }
}