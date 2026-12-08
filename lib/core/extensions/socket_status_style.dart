import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/enums/socket_status.dart';

extension SocketStatusStyle on SocketStatus {
  String get label => switch (this) {
    SocketStatus.connected => AppStrings.live,
    SocketStatus.connecting => AppStrings.connecting,
    SocketStatus.reconnecting => AppStrings.reconnecting,
    SocketStatus.disconnected => AppStrings.offline,
  };

  Color get color => switch (this) {
    SocketStatus.connected => Colors.green,
    SocketStatus.connecting || SocketStatus.reconnecting => Colors.orange,
    SocketStatus.disconnected => Colors.red,
  };
}
