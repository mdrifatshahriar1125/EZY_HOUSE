class MessageModel {
  final String id;
  final String senderName;
  final String senderAvatar;
  final String lastMessage;
  final String time;
  final bool isRead;

  const MessageModel({
    required this.id,
    required this.senderName,
    required this.senderAvatar,
    required this.lastMessage,
    this.time = '9:15 AM',
    this.isRead = false,
  });

  static const List<MessageModel> demoMessages = [
    MessageModel(
      id: '1',
      senderName: 'Rahim Uddin',
      senderAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      lastMessage: 'ভাইয়া, বসুন্ধরার ফ্ল্যাটটা কি এখনও ফাঁকা আছে?',
    ),
    MessageModel(
      id: '2',
      senderName: 'Fahim Rahman',
      senderAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
      lastMessage: 'Yes, the office space is still available.',
    ),
    MessageModel(
      id: '3',
      senderName: 'Saad Hossain',
      senderAvatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
      lastMessage: 'ভাড়া কি কিছুটা কমানো যাবে?',
    ),
    MessageModel(
      id: '4',
      senderName: 'Rakibul Islam',
      senderAvatar: 'https://images.unsplash.com/photo-1519345182560-3f2917c472ef?w=200',
      lastMessage: 'I will visit the property tomorrow at 4 PM.',
    ),
    MessageModel(
      id: '5',
      senderName: 'Alvir Hasan',
      senderAvatar: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200',
      lastMessage: 'গ্যাস এবং পানির বিল কি ভাড়ার সাথে ইনক্লুডেড?',
    ),
    MessageModel(
      id: '6',
      senderName: 'Shariful Alam',
      senderAvatar: 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200',
      lastMessage: 'Sorry, the room is already rented out.',
    ),
  ];

  static const List<MessageModel> demoRenterMessages = [
    MessageModel(
      id: 'r1',
      senderName: 'Zarif Khan',
      senderAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      lastMessage: 'ভাই, ব্যাচেলরদের জন্য কি সিট হবে?',
    ),
    MessageModel(
      id: 'r2',
      senderName: 'Tohha Reza',
      senderAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
      lastMessage: 'Could you please send some inside pictures?',
    ),
    MessageModel(
      id: 'r3',
      senderName: 'Sabbir Ahmed',
      senderAvatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
      lastMessage: 'Is the family room available from next month?',
    ),
    MessageModel(
      id: 'r4',
      senderName: 'Emon Chowdhury',
      senderAvatar: 'https://images.unsplash.com/photo-1519345182560-3f2917c472ef?w=200',
      lastMessage: 'ফ্যামিলি নিয়ে থাকার জন্য কেমন হবে জায়গাটা?',
    ),
    MessageModel(
      id: 'r5',
      senderName: 'Tarek Munshi',
      senderAvatar: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200',
      lastMessage: 'ঠিকানাটা আরেকবার টেক্সট করে দিন। আমি আসছি।',
    ),
    MessageModel(
      id: 'r6',
      senderName: 'Ovi Hasan',
      senderAvatar: 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200',
      lastMessage: 'অ্যাডভান্স কত মাসের দিতে হবে?',
    ),
  ];
}

class ChatMessage {
  final String text;
  final bool isMe;
  final String? imageUrl;
  final String? time;

  const ChatMessage({
    required this.text,
    required this.isMe,
    this.imageUrl,
    this.time,
  });

  static const List<ChatMessage> demoChat = [
    ChatMessage(text: 'Hello bhai, is the flat still available?', isMe: true),
    ChatMessage(text: 'Yes, it is available from the 1st of next month.', isMe: false),
    ChatMessage(text: 'Great! Can you please share some inside pictures of the rooms?', isMe: true),
    ChatMessage(
      text: 'Sure, here is the master bedroom.',
      isMe: false,
      imageUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=400',
    ),
    ChatMessage(
      text: 'And this is the living space.',
      isMe: false,
      imageUrl: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=400',
    ),
    ChatMessage(text: 'Looks amazing! When can I come for a visit?', isMe: true),
  ];
}
