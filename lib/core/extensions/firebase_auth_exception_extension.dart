import 'package:firebase_auth/firebase_auth.dart';

import '../classes/failure.dart';

extension FirebaseAuthExceptionExtension on FirebaseAuthException {
  Failure toFailure() {
    switch (code) {
      case 'email-already-in-use':
        return const UnknownFailure(message: 'Email already exists');

      case 'weak-password':
        return const UnknownFailure(message: 'Password is too weak');

      case 'invalid-email':
        return const UnknownFailure(message: 'Invalid email address');

      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return const UnauthorizedFailure();

      case 'network-request-failed':
        return const NoInternetFailure();

      default:
        return UnknownFailure(message: message ?? 'Something went wrong');
    }
  }
}
