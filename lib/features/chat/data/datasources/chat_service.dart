import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

@lazySingleton
class ChatService {
  WebSocketChannel? _channel;
  Stream? _broadcastStream;
  
  // Stream to expose incoming messages to UI
  Stream get stream => _broadcastStream ?? Stream.empty();

  /// Connect to the WebSocket Server
  void connect(String jwtToken) {
    if (_channel != null) return;
    
    final wsUrl = dotenv.env['CHAT_WS_URL'] ?? 'ws://localhost:8080/ws';
    // Ensure we handle secure/insecure correctly if needed
    // Assuming backend handles query param token
    final uri = Uri.parse('$wsUrl?token=$jwtToken');
    
    try {
      _channel = WebSocketChannel.connect(uri);
      _broadcastStream = _channel!.stream.asBroadcastStream();
      print("Chat Service Connected to $wsUrl");
    } catch (e) {
      print("Chat Service Connection Error: $e");
    }
  }

  /// Disconnect
  void disconnect() {
    _channel?.sink.close();
    _channel = null;
    _broadcastStream = null;
  }

  /// Join a specific conversation room
  void joinConversation(int conversationId) {
    _send({
      "type": "join",
      "conversation_id": conversationId,
    });
  }

  /// Send a text message
  void sendMessage(int conversationId, String content) {
    print('ChatService: Sending message to $conversationId: $content');
    _send({
      "type": "message",
      "conversation_id": conversationId,
      "content": content,
    });
  }

  void _send(Map<String, dynamic> data) {
    if (_channel == null) {
      print("ChatService Error: WebSocket not connected. Cannot send: $data");
      return;
    }
    try {
      final jsonPayload = jsonEncode(data);
      _channel!.sink.add(jsonPayload);
      print("ChatService: Sent payload: $jsonPayload");
    } catch (e) {
      print("ChatService Error: Failed to send data: $e");
    }
  }
}
