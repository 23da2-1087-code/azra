import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAvailability {
  FirebaseAvailability._();

  static bool isReady = false;

  static User? get currentUser {
    if (!isReady) return null;
    try {
      return FirebaseAuth.instance.currentUser;
    } catch (_) {
      return null;
    }
  }

  static String? get currentUid => currentUser?.uid;

  static Future<void> signOut() async {
    if (!isReady) return;
    try {
      await FirebaseAuth.instance.signOut();
    } catch (_) {}
  }
}
