import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class StudentChatForumPage extends StatefulWidget {
  const StudentChatForumPage({super.key});

  @override
  State<StudentChatForumPage> createState() => _StudentChatForumPageState();
}

class _StudentChatForumPageState extends State<StudentChatForumPage> {
  final TextEditingController _messageController = TextEditingController();
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final ScrollController _scrollController = ScrollController();

  // Dummy chat messages for demonstration
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Halo semuanya!', 'isSent': false, 'avatar': Colors.grey.shade800},
    {'text': 'Ada yang bisa bantu tugas algoritma?', 'isSent': false, 'avatar': Colors.red},
    {'text': 'Saya bisa bantu, ada yang bingung di bagian mana?', 'isSent': true, 'avatar': const Color(0xFF6366F1)},
    {'text': 'Terima kasih banyak!', 'isSent': false, 'avatar': Colors.teal},
    {'text': 'Sama-sama 😊', 'isSent': false, 'avatar': Colors.lightGreen},
    {'text': 'Btw, ada yang udah ngerjain UTS?', 'isSent': false, 'avatar': Colors.teal},
    {'text': 'Udah, lumayan susah ya', 'isSent': false, 'avatar': Colors.lightGreen},
    {'text': 'Iya nih, tapi bisa dikerjakan kok', 'isSent': false, 'avatar': Colors.red},
    {'text': 'Semangat semuanya! 💪', 'isSent': true, 'avatar': const Color(0xFF6366F1)},
    {'text': 'Kalau ada kesulitan bisa tanya di grup ini ya', 'isSent': false, 'avatar': Colors.grey.shade800},
    {'text': 'Siap, terima kasih!', 'isSent': false, 'avatar': Colors.red},
    {'text': 'Sama-sama, sukses selalu!', 'isSent': false, 'avatar': Colors.teal},
    {'text': 'Amin! 🙏', 'isSent': false, 'avatar': Colors.lightGreen},
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    
    final newMessage = {
      'text': _messageController.text,
      'isSent': true,
      'avatar': const Color(0xFF6366F1),
    };
    
    final index = _messages.length;
    _messages.add(newMessage);
    _listKey.currentState?.insertItem(index, duration: const Duration(milliseconds: 400));
    _messageController.clear();
    
    // Auto scroll to bottom after sending
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildMessageItem(Map<String, dynamic> message, Animation<double> animation, bool isDarkMode) {
    final isSent = message['isSent'] as bool;
    
    return SlideTransition(
      position: Tween<Offset>(
        begin: isSent ? const Offset(0.3, 0) : const Offset(-0.3, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      )),
      child: FadeTransition(
        opacity: animation,
        child: Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Row(
            mainAxisAlignment: isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isSent) ...[
                Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    color: message['avatar'] as Color,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8.w),
              ],
              
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    gradient: isSent 
                        ? const LinearGradient(
                            colors: [Color(0xFF9C2CF3), Color(0xFF3A49F9)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: !isSent 
                        ? (isDarkMode ? const Color(0xFF262F44) : const Color(0xFFF1F5F9))
                        : null,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    message['text'] as String,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: isSent ? Colors.white : (isDarkMode ? Colors.white : const Color(0xFF1E293B)),
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
              
              if (isSent) ...[
                SizedBox(width: 8.w),
                Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF9C2CF3), Color(0xFF3A49F9)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF0F172A) : Colors.white,
      body: Column(
        children: [
          // Header - Brand Gradient
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF9C2CF3), Color(0xFF3A49F9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => context.pop(),
                        icon: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18.sp,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ),
                    Text(
                      'Forum Diskusi',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),


          // Messages List
          Expanded(
            child: AnimatedList(
              key: _listKey,
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              initialItemCount: _messages.length,
              itemBuilder: (context, index, animation) {
                return _buildMessageItem(_messages[index], animation, isDarkMode);
              },
            ),
          ),

          // Floating Capsule Input Field - Unified Design
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 30.h),
            child: Container(
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(32.r),
                border: Border.all(
                  color: const Color(0xFF9C2CF3).withOpacity(0.2),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF9C2CF3).withOpacity(0.12),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Emoji Button
                  SizedBox(width: 12.w),
                  Icon(
                    Icons.sentiment_very_satisfied_rounded,
                    color: const Color(0xFF9C2CF3),
                    size: 26.sp,
                  ),
                  
                  // Unified Text Input
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: isDarkMode ? Colors.white : const Color(0xFF1E293B),
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ketik pesan...',
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF94A3B8),
                        ),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  
                  // Send Button
                  GestureDetector(
                    onTap: _sendMessage,
                    child: Container(
                      margin: EdgeInsets.all(4.w),
                      padding: EdgeInsets.all(8.w),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF9C2CF3), Color(0xFF3A49F9)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
