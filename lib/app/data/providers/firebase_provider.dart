import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseProvider {
  FirebaseProvider._();

  static final FirebaseProvider instance =
      FirebaseProvider._();

  final FirebaseAuth auth = FirebaseAuth.instance;

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  User? get currentUser => auth.currentUser;

  CollectionReference<Map<String, dynamic>>
      get usersCollection =>
          firestore.collection('users');

  CollectionReference<Map<String, dynamic>>
      get tasksCollection =>
          firestore.collection('tasks');
}