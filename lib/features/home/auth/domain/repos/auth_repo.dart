// AUTH REPOSITORY CONTRACT
// This defines what authentication features our app supports.
// FirebaseAuthRepo implements this.

import '../entities/app_user.dart';

abstract class AuthRepo {
  // Login with email + password
  Future<AppUser?> loginEmailPassword(String email, String password);

  // Register with name + email + password
  Future<AppUser?> registerNameEmailPassword(
      String name, String email, String password);

  // Logout user
  Future<void> logout();

  // Get currently logged-in user (if any)
  Future<AppUser?> getCurrentUser();

  // Send forgot-password email
  Future<String> sendPasswordResetEmail(String email);

  // Permanently delete account
  Future<void> deleteAccount();
}
