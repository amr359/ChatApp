import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

final FirebaseFirestore _firestore = FirebaseFirestore.instance;
final FirebaseAuth _auth = FirebaseAuth.instance;

Future<void> saveUserToFirestore(User user) async {
  await _firestore.collection("users").doc(user.uid).set({
    "uid": user.uid,
    "email": user.email,
    "username": user.email!.split('@')[0], // ممكن تغير حسب اختيارك
    "createdAt": FieldValue.serverTimestamp(),
  });
}
