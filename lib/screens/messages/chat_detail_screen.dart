import 'dart:ui';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/message_model.dart';
import '../../services/image_upload_service.dart';

class ChatDetailScreen extends StatefulWidget {
  final MessageModel contact;
  const ChatDetailScreen({super.key, required this.contact});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _msgCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    _messages.addAll(ChatMessage.demoChat);
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollCtrl.hasClients) {
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent + 200,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: text,
        time: '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
        isMe: true,
      ));
      _msgCtrl.clear();
    });
    
    Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
  }

  Future<void> _sendImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;

    setState(() => _isUploading = true);
    final url = await ImageUploadService.uploadImage(File(file.path));
    setState(() => _isUploading = false);

    if (url != null) {
      setState(() {
        _messages.add(ChatMessage(
          text: 'Photo',
          time: '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
          isMe: true,
          imageUrl: url,
        ));
      });
      Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to upload image. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
              ),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Hero(
                    tag: HeroTags.chatAvatar(widget.contact.id),
                    child: CircleAvatar(radius: 20, backgroundImage: CachedNetworkImageProvider(widget.contact.senderAvatar)),
                  ),
                  const SizedBox(width: 10),
                  Text(widget.contact.senderName, style: AppTextStyles.titleMedium),
                  const Spacer(),
                  const Icon(Icons.call, color: AppColors.primaryBlue),
                ],
              ),
            ),
            // Chat messages
            Expanded(
              child: ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (_, i) {
                  final c = _messages[i];
                  return Align(
                    alignment: c.isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                          child: Container(
                            padding: c.imageUrl != null ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: c.isMe
                                  ? AppColors.primaryBlue.withOpacity(0.85)
                                  : Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                              border: Border.all(color: c.isMe ? Colors.transparent : Colors.grey.shade200),
                            ),
                            child: c.imageUrl != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                                    child: CachedNetworkImage(
                                      imageUrl: c.imageUrl!,
                                      width: 200, height: 140, fit: BoxFit.cover,
                                      placeholder: (_, __) => Container(width: 200, height: 140, color: AppColors.surfaceLight),
                                      errorWidget: (_, __, ___) => Container(width: 200, height: 140, color: AppColors.surfaceLight),
                                    ),
                                  )
                                : Text(
                                    c.text,
                                    style: c.isMe ? AppTextStyles.bodyWhite : AppTextStyles.bodyMedium,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_isUploading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: SizedBox(
                  height: 20, width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            // Input bar
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, -2))],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(24)),
                      child: TextField(
                        controller: _msgCtrl,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: AppTextStyles.bodySmall,
                          border: InputBorder.none,
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: _sendImage,
                                child: const Icon(Icons.attach_file, color: AppColors.textSecondary, size: 20),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: _sendImage,
                                child: const Icon(Icons.camera_alt_outlined, color: AppColors.textSecondary, size: 20),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: Container(
                      width: 44, height: 44,
                      decoration: const BoxDecoration(color: AppColors.primaryBlue, shape: BoxShape.circle),
                      child: const Icon(Icons.send, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
