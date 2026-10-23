import 'package:firebase_core/firebase_core.dart';

import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/failure.dart';

extension FirebaseExceptionExtension on FirebaseException {
  Failure toFailure() {
    switch (code) {
      case 'unavailable':
      case 'network-request-failed':
        return const NoInternetFailure();

      case 'permission-denied':
      case 'unauthenticated':
        return const UnauthorizedFailure();

      case 'not-found':
        return const NoDataFailure();

      case 'invalid-argument':
      case 'failed-precondition':
      case 'out-of-range':
        return const BadRequestFailure();

      case 'internal':
      case 'data-loss':
      case 'deadline-exceeded':
      case 'resource-exhausted':
      case 'aborted':
        return const ServerFailure();

      default:
        return UnknownFailure(message: message ?? code);
    }
  }
}
