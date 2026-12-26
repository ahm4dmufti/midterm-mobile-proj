import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

// UserProvider: keeps the logged in user and the last error message.
// When something changes we call notifyListeners() so the pages build again.
class UserProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  User? _user;
  // The translation key of the last error, for example 'error_wrong_login'.
  String? _errorMessage;

  User? get user => _user;
  String? get errorMessage => _errorMessage;

  // Each function returns true if the user is now logged in.
  Future<bool> login(String email, String password) async {
    try {
      _user = await _authService.login(email, password);
      _errorMessage = null;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _errorKeyFor(e.code);
    }
    notifyListeners();
    return _user != null;
  }

  Future<bool> signUp(String name, String email, String password) async {
    try {
      _user = await _authService.signUp(name, email, password);
      _errorMessage = null;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _errorKeyFor(e.code);
    }
    notifyListeners();
    return _user != null;
  }

  Future<bool> signInWithGoogle() async {
    try {
      _user = await _authService.signInWithGoogle();
      _errorMessage = null;
    } catch (e) {
      // Google failed, or the user closed the Google window.
      // debugPrint writes the real error in the console, to help us fix it.
      debugPrint('Google sign-in error: $e');
      _errorMessage = 'error_google';
    }
    notifyListeners();
    return _user != null;
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    notifyListeners();
  }

  // Turns Firebase's error code into a clear message (a translation key).
  String _errorKeyFor(String code) {
    if (code == 'invalid-credential' ||
        code == 'wrong-password' ||
        code == 'user-not-found') {
      return 'error_wrong_login';
    }
    if (code == 'email-already-in-use') return 'error_email_used';
    if (code == 'weak-password') return 'error_weak_password';
    if (code == 'invalid-email') return 'error_invalid_email';
    return 'error_unknown';
  }
}
