# Frontend Integration Guide (Flutter)

This guide provides implementation details for connecting a Flutter application to the SIAKAD Chat Service.

## Prerequisites

Add the following dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  web_socket_channel: ^3.0.0
  http: ^1.2.0
  # providers / bloc / riverpod for state management (optional but recommended)
```

## Configuration

In your Flutter app configuration (e.g., `.env`), define:

```properties
# Development
CHAT_BASE_URL=https://localhost
CHAT_WS_URL=wss://localhost/ws

# Production
# CHAT_BASE_URL=https://chat.yusufsoftware.my.id
# CHAT_WS_URL=wss://chat.yusufsoftware.my.id/ws
```

## 1. WebSocket Connection

Create a service to manage the WebSocket connection. This service should handle connecting, listening for messages, and sending events.

### `ChatService` Implementation

```dart
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:http/http.dart' as http;

class ChatService {
  WebSocketChannel? _channel;
  final String _baseUrl = "https://chat.yusufsoftware.my.id"; // Use env var
  final String _wsUrl = "wss://chat.yusufsoftware.my.id/ws"; // Use env var
  
  // Stream to expose incoming messages to UI
  Stream get stream => _channel?.stream ?? Stream.empty();

  /// Connect to the WebSocket Server
  void connect(String jwtToken) {
    if (_channel != null) return;

    final uri = Uri.parse('$_wsUrl?token=$jwtToken');
    _channel = WebSocketChannel.connect(uri);
    
    print("Chat Service Connected");
  }

  /// Disconnect
  void disconnect() {
    _channel?.sink.close();
    _channel = null;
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
    _send({
      "type": "message",
      "conversation_id": conversationId,
      "content": content,
    });
  }

  void _send(Map<String, dynamic> data) {
    if (_channel == null) {
      print("Error: WebSocket not connected");
      return;
    }
    _channel!.sink.add(jsonEncode(data));
  }
}

// ==========================================
// EXAMPLE UI USAGE (ChatScreenState)
// ==========================================
/*
  final TextEditingController _controller = TextEditingController();

  void _handleSend() {
    if (_controller.text.isEmpty) return;
    
    // 1. Send via WebSocket (Instant)
    chatService.sendMessage(widget.conversationId, _controller.text);
    
    // 2. Clear Input
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: MessageList()), // Your list view
        Row(
          children: [
            Expanded(child: TextField(controller: _controller)),
            IconButton(
              icon: Icon(Icons.send),
              onPressed: _handleSend, // <--- Call send here
            ),
          ],
        )
      ],
    );
  }
*/
```

## 2. Conversation Interface (UI Logic)

When a user opens a chat room (e.g., `ChatPage`):

1.  **Init:** Call `chatService.joinConversation(id)`.
2.  **Load History:** Call REST API to get previous messages.
3.  **Listen:** Listen to `chatService.stream` for new real-time messages.

### Loading History (REST API)

```dart
Future<List<Message>> fetchHistory(String token, int conversationId, {int? cursor}) async {
  final url = Uri.parse('$_baseUrl/conversations/$conversationId/messages?limit=20${cursor != null ? "&cursor=$cursor" : ""}');
  
  final response = await http.get(
    url, 
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    // Parse data['data'] to List<Message>
    return (data['data'] as List).map((e) => Message.fromJson(e)).toList();
  } else {
    throw Exception("Failed to load history");
  }
}
```

## 3. Handling Incoming Events

The WebSocket will send JSON events. You need to handle them in your stream listener:

```dart
chatService.stream.listen((message) {
  final data = jsonDecode(message);
  
  switch (data['type']) {
    case 'message':
      // Add new message to UI list
      final newMessage = Message.fromJson(data['message']);
      _addMessageToUI(newMessage);
      break;
      
    case 'error':
      print("Chat Error: ${data['error']}");
      break;
     
    // Handle 'joined', 'left' if needed
  }
});
```

## 4. SSL/TLS Note for Flutter

If you are testing locally with **self-signed certificates**, Flutter/Dart will reject the connection by default.

**For Development Only (HttpOverrides):**
Add this to your `main.dart` *before* `runApp`:

```dart
import 'dart:io';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

void main() {
  HttpOverrides.global = MyHttpOverrides(); // DANGER: Remove in Production!
  runApp(MyApp());
}
```
> **WARNING:** Remove `HttpOverrides` before building for production release!

## 5. API Reference Summary

Bingung endpoint mana buat apa? Ini cheat sheet-nya:

### HTTP Endpoints (REST)
Base URL: `https://chat.yusufsoftware.my.id`

| Method | Endpoint | Fungsi | Payload/Params |
|:---:|:---|:---|:---|
| **GET** | `/conversations` | List semua chat room user | - |
| **POST** | `/conversations` | Buat chat room baru (Private/Group/Community) | `{type: "private", participants: [id]}` |
| **GET** | `/conversations/:id/messages` | Load history chat | `?cursor=0&limit=20` |
| **GET** | `/conversations/:id/participants` | List member chat room | - |
| **GET** | `/communities` | List komunitas publik | - |
| **POST** | `/communities/:id/join` | Gabung komunitas | `{message: "Halo"}` |

### WebSocket Events
URL: `wss://chat.yusufsoftware.my.id/ws?token=JWT_TOKEN`

| Tipe Event (Kirim) | Fungsi | Payload |
|:---|:---|:---|
| **`join`** | Masuk ke specific room (untuk listen real-time) | `{type: "join", conversation_id: 1}` |
| **`leave`** | Keluar dari pantauan room | `{type: "leave", conversation_id: 1}` |
| **`message`** | **KIRIM PESAN** | `{type: "message", conversation_id: 1, content: "Halo"}` |

## 6. Konsep "Optimistic UI" vs Server Broadcast

Di screenshot yang kamu kirim ada istilah **"Optimistic UI"**. Ini maksudnya:

1.  **User Ketik Pesan** -> Klik Send.
2.  **Optimistic UI (Frontend)**: Langsung tempel pesan itu di layar (seolah-olah sukses) *sebelum* dapet balasan server. Biar terasa instant.
    *   *Tips:* Tandai statusnya "Sending..." (jam pasir).
3.  **Kirim via WebSocket**: `chatService.sendMessage(...)`.
4.  **Server Terima**: Simpan ke DB -> Broadcast balik ke semua member (termasuk pengirim).
5.  **Frontend Terima Balikan**:
    *   Kalau sukses: Update status pesan jadi "Sent" (centang).
    *   Kalau error: Tampilkan "Gagal Kirim" (tanda seru).

Server kita pakai sistem **Broadcast**. Jadi kalau kamu kirim pesan, kamu juga akan dapat balikan pesan itu via WebSocket sebagai konfirmasi.
