import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

// AuthService: ALL the talking to Firebase Authentication lives here.
// The UserProvider calls these functions; the pages never call Firebase directly.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // google_sign_in must be set up ONE time only, so we remember if we did it.
  static bool _googleReady = false;

  // LOG IN with email and password.
  // If it fails, Firebase throws a FirebaseAuthException (the provider catches it).
  Future<User?> login(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  }

  // SIGN UP: makes a new account and saves the user's name on it.
  Future<User?> signUp(String name, String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await result.user?.updateDisplayName(name);
    return result.user;
  }

  // CONTINUE WITH GOOGLE (the bonus).
  Future<User?> signInWithGoogle() async {
    // In a web browser (Chrome) Firebase opens the Google popup by itself.
    if (kIsWeb) {
      final result = await _auth.signInWithPopup(GoogleAuthProvider());
      return result.user;
    }

    // On a phone we use the google_sign_in package.
    if (!_googleReady) {
      await GoogleSignIn.instance.initialize();
      _googleReady = true;
    }
    // 1. Show the Google account picker.
    final account = await GoogleSignIn.instance.authenticate();
    // 2. Google gives us an idToken that proves who the user is.
    // 3. We turn it into a Firebase credential and log in to Firebase with it.
    final credential = GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
    final result = await _auth.signInWithCredential(credential);
    return result.user;
  }

  // LOG OUT from Google (if we used it) and from Firebase.
  Future<void> logout() async {
    if (!kIsWeb && _googleReady) await GoogleSignIn.instance.signOut();
    await _auth.signOut();
  }
}
