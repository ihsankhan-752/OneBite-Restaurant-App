import 'package:onebite/core/api_constants.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketServices {
  static IO.Socket? _socket;

  static void connect(String restaurantId) {
    _socket = IO.io(
      ApiConstants.socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    _socket!.connect();

    _socket!.onConnect((_) {
      print("Socket Connected");
      _socket!.emit("join", restaurantId);
    });
  }

  static void onNewOrder(Function(dynamic) callback) {
    _socket?.on('new_order', callback);
  }

  static void disconnect() {
    _socket?.disconnect();
    _socket = null;
  }
}
