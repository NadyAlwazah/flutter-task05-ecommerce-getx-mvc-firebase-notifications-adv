import 'dart:async';

import 'package:web_socket_channel/web_socket_channel.dart';

/// Transport only: opens, sends and closes. No UI and no business logic.
class WebSocketService {
  WebSocketChannel? _channel;

  /// Completes once the connection is really open, otherwise throws.
  Future<Stream<dynamic>> connect(
    String url, {
    required Duration timeout,
  }) async {
    disconnect();
    final channel = WebSocketChannel.connect(Uri.parse(url));
    _channel = channel;
    await channel.ready.timeout(timeout);
    return channel.stream;
  }

  void send(String message) => _channel?.sink.add(message);

  void disconnect() {
    final channel = _channel;
    _channel = null;
    // Not awaited: closing a socket that never opened may not complete.
    channel?.sink.close().catchError((_) {});
  }
}
