import 'package:firebase_auth/firebase_auth.dart';

import '../classes/status_class.dart';

extension FirebaseAuthExceptionExtension on FirebaseAuthException {
  StatusClass toStatusClass() {
    switch (code) {
      case 'email-already-in-use':
        return StatusClass.getAnotherError(message: 'Email already exists');

      case 'weak-password':
        return StatusClass.getAnotherError(message: 'Password is too weak');

      case 'invalid-email':
        return StatusClass.getAnotherError(message: 'Invalid email address');

      case 'user-not-found':
        return StatusClass.getAnotherError(message: 'User not found');

      case 'wrong-password':
        return StatusClass.getAnotherError(message: 'Incorrect password');

      case 'invalid-credential':
        return StatusClass.getAnotherError(
          message: 'Invalid email or password',
        );

      case 'too-many-requests':
        return StatusClass.getAnotherError(
          message: 'Too many attempts, please try again later',
        );

      case 'network-request-failed':
        return StatusClass.noInternet;

      default:
        return StatusClass.getAnotherError(
          message: message ?? 'Something went wrong',
        );
    }
  }
}
