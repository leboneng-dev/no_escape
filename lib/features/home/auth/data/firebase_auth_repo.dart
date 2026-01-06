// FIREBASE AS OUR BACKEND
// This repository handles all authentication logic using FirebaseAuth.

import 'package:firebase_auth/firebase_auth.dart';
import 'package:no_escape/features/home/auth/domain/entities/app_user.dart';
import 'package:no_escape/features/home/auth/domain/repos/auth_repo.dart';

class FirebaseAuthRepo implements AuthRepo {
  // Firebase Auth instance
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  // LOGIN - Email & Password
  @override
  Future<AppUser?> loginEmailPassword(String email, String password) async {
    try {
      // Attempt Firebase sign-in
      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Return application user model
      return AppUser(
        uid: userCredential.user!.uid,
        email: userCredential.user!.email ?? email,
      );
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // REGISTER - Name, Email & Password
  @override
  Future<AppUser?> registerNameEmailPassword(
      String name, String email, String password) async {
    try {
      // Attempt Firebase sign-up
      final userCredential =
          await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // NOTE: Name is currently not stored anywhere.
      // If needed, save to Firestore.

      // Return application user model
      return AppUser(
        uid: userCredential.user!.uid,
        email: userCredential.user!.email ?? email,
      );
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // DELETE ACCOUNT
  @override
  Future<void> deleteAccount() async {
    try {
      final user = firebaseAuth.currentUser;

      // Ensure user is logged in
      if (user == null) throw Exception('No user logged in.');

      // Firebase may require re-auth in some cases
      await user.delete();

      // Log user out after deletion
      await logout();
    } catch (e) {
      throw Exception('Failed to delete account: $e');
    }
  }

  // GET CURRENT USER
  @override
  Future<AppUser?> getCurrentUser() async {
    final firebaseUser = firebaseAuth.currentUser;

    // No user logged in
    if (firebaseUser == null) return null;

    // Logged-in user exists
    return AppUser(
      uid: firebaseUser.uid,
      email: firebaseUser.email ?? '',
    );
  }

  // LOGOUT
  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  // PASSWORD RESET EMAIL
  @override
  Future<String> sendPasswordResetEmail(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
      return "Password reset email sent! Check your inbox.";
    } catch (e) {
      return "An error occurred: $e";
    }
  }
}
