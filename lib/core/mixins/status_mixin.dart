import 'package:get/get.dart';

import '../classes/status_class.dart';

mixin StatusMixin on GetxController {
  StatusClass status = StatusClass.init;

  bool get isLoading => status == StatusClass.isLoading;
  void changeStatus(StatusClass newStatus) {
    status = newStatus;
    update();
  }
}
