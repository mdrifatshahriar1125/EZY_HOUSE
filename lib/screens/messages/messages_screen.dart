import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../core/animations/hero_tags.dart';
import '../../models/message_model.dart';
import '../../navigation/app_router.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final msgs = MessageModel.demoMessages;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('Messages', style: AppTextStyles.headlineLarge),
                  const Spacer(),
                  const Icon(Icons.search, color: AppColors.textSecondary),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: msgs.length,
                itemBuilder: (_, i) {
                  final m = msgs[i];
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 300 + (i * 80)),
                    curve: Curves.easeOutCubic,
                    builder: (context, val, child) {
                      return Opacity(
                        opacity: val,
                        child: Transform.translate(offset: Offset(0, 20 * (1 - val)), child: child),
                      );
                    },
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.chatDetail, arguments: m),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primaryBlue.withOpacity(0.85), AppColors.primaryPurple.withOpacity(0.75)],
                          ),
                          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                          boxShadow: [BoxShadow(color: AppColors.primaryBlue.withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 4))],
                        ),
                        child: Row(
                          children: [
                            Hero(
                              tag: HeroTags.chatAvatar(m.id),
                              child: CircleAvatar(
                                radius: 24,
                                backgroundImage: CachedNetworkImageProvider(m.senderAvatar),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(m.senderName, style: AppTextStyles.titleWhite.copyWith(fontSize: 15)),
                                  Text(m.lastMessage, style: AppTextStyles.bodyWhiteSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                ],
                              ),
                            ),
                            Text(m.time, style: AppTextStyles.bodyWhiteSmall.copyWith(fontSize: 11)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
