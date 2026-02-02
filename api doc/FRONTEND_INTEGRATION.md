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

### JSON Data Examples

**1. Response `GET /conversations`** (List Chat)
```json
{
  "success": true,
  "data": [
    {
      "id": 101,
      "type": "class",
      "name": "Pemrograman Mobile - TI 2024",
      "unread_count": 2,
      "last_message": {
        "content": "Halo mahasiswa semua",
        "sender_name": "Pak Dosen",
        "created_at": "2026-02-01T10:00:00Z"
      }
    },
    {
      "id": 205,
      "type": "private",
      "name": "Budi Santoso",
      "unread_count": 0,
      "last_message": null
    }
  ]
}
```

**2. Response `GET /conversations/:id/messages`** (Chat History)
```json
{
  "success": true,
  "data": [
    {
      "id": 5055,
      "conversation_id": 101,
      "content": "Besok kita quiz ya",
      "message_type": "text",
      "sender_id": 10,
      "sender_name": "Pak Dosen",
      "sender_role": "dosen",
      "sender_avatar": "https://example.com/avatar.jpg",
      "created_at": "2026-02-01T10:05:00Z"
    }
  ],
  "meta": {
    "next_cursor": 5040,
    "has_more": true
  }
}
```

**3. Request `POST /conversations`** (Mulai Chat Private)
```json
{
  "type": "private",
  "participants": [123] 
}
// Note: [123] adalah ID user lawan bicara (Target User ID)
```

**4. Response `GET /conversations/:id/participants`** (Member Chat)
```json
{
  "success": true,
  "data": [
    {
      "conversation_id": 101,
      "user_id": 10,
      "participant_role": "admin",
      "user_name": "Pak Dosen",
      "user_role": "dosen",
      "user_avatar": "https://...",
      "joined_at": "2026-01-01T00:00:00Z"
    },
    {
      "conversation_id": 101,
      "user_id": 123,
      "participant_role": "member",
      "user_name": "Mahasiswa A",
      "user_role": "mahasiswa",
      "joined_at": "2026-01-02T00:00:00Z"
    }
  ]
}
```

**5. Response `GET /communities`** (List Komunitas Publik)
```json
{
  "success": true,
  "data": [
    {
      "id": 501,
      "type": "community",
      "name": "Komunitas Coding",
      "description": "Tempat belajar coding bareng",
      "participant_count": 150
    }
  ]
}
```

**6. Request `POST /communities/:id/join`** (Gabung Komunitas)
```json
{
  "message": "Saya ingin bergabung untuk belajar Golang"
}
```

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

## 7. Managing Community Requests (Admin/Creator)

Jika user adalah pembuat komunitas (atau admin), mereka bisa melihat dan memproses permintaan gabung.

### Endpoints (REST)

| Method | Endpoint | Fungsi | Payload/Params |
|:---:|:---|:---|:---|
| **GET** | `/communities/:id/requests` | List permintaan gabung yang pending | - |
| **POST** | `/communities/:id/requests/:user_id/approve` | **Terima** user masuk community | - |
| **POST** | `/communities/:id/requests/:user_id/reject` | **Tolak** user | - |

### JSON Data Examples

**1. Response `GET /communities/:id/requests`** (List Pending)
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "user_id": 105,
      "user_name": "Maba 2024",
      "user_role": "mahasiswa",
      "message": "Saya ingin bergabung",
      "requested_at": "2026-02-01T12:00:00Z"
    }
  ]
}
```

**2. Response `POST .../approve` atau `.../reject`**
```json
{
  "success": true,
  "message": "Request approved successfully"
}
```

### UI Flow Suggestion
1.  Di halaman detail komunitas (untuk Admin), tampilkan badge/icon jika ada pending request.
2.  Buat screen khusus "Join Requests".
3.  List semua request user.
4.  Ada tombol "Accept" dan "Reject" di tiap item.
5.  Saat tombol ditekan, panggil API `approve`/`reject`, lalu hapus item dari list lokal.

## 8. Community Settings & Member Management (Admin Only)

Fitur tambahan untuk admin komunitas: kick member, ubah role, dan update info komunitas.

### Endpoints

| Method | Endpoint | Fungsi | Payload |
|:---:|:---|:---|:---|
| **PUT** | `/communities/:id` | Update nama/deskripsi | `{name: "Baru", description: "..."}` |
| **DELETE** | `/communities/:id/members/:user_id` | Kick member | - |
| **PATCH** | `/communities/:id/members/:user_id/role` | Ubah role member | `{role: "admin" \| "moderator" \| "member"}` |

### JSON Data Examples

**1. Request `PUT /communities/:id`**
```json
{
  "name": "Komunitas Golang Indonesia",
  "description": "Diskusi seputar Go programming language"
}
```

**2. Request `PATCH .../role`**
```json
{
  "role": "moderator"
}
```

**3. Response (Success)**
```json
  }
}
```

## 9. Additional Features & Missing Endpoints

Berikut adalah endpoint tambahan yang mungkin belum tercover di atas.

### Endpoints

| Method | Endpoint | Fungsi | Payload/Params |
|:---:|:---|:---|:---|
| **POST** | `/communities/:id/leave` | Keluar dari komunitas | - |
| **DELETE** | `/communities/:id/join` | Batalkan request join (Cancel) | - |
| **GET** | `/me/requests` | List join request saya (User) | - |
| **GET** | `/conversations/:id/sync` | Get sync metadata (Last Msg ID) | - |
| **GET** | `/conversations/:id/sync/messages` | Sync pesan offline/missed | `?since_id=100&limit=50` |

### JSON Data Examples

**1. Response `GET /me/requests`** (Cek status join saya)
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "conversation_id": 501,
      "status": "pending",
      "requested_at": "2026-02-01T12:00:00Z"
    }
  ]
}
```

**2. Response `GET /conversations/:id/sync`** (Cek last ID di server)
```json
{
  "success": true,
  "data": {
    "last_message_id": 6050,
    "total_messages": 150
  }
}
```
*Gunakan ini untuk dibandingkan dengan last_message_id di local database HP.*

**3. Response `GET /conversations/:id/sync/messages?since_id=5000`**
*Mengambil pesan yang ID-nya > 5000 (pesan baru yang belum masuk HP)*.
```json
{
  "success": true,
  "data": [
    { "id": 5001, "content": "..." },
    { "id": 5002, "content": "..." }
  ],
  "meta": {
    "has_more": false
  }
}
```

