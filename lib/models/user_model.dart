class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String avatarUrl;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone = '',
    this.avatarUrl = '',
  });

  static const UserModel demo = UserModel(
    id: '1',
    fullName: 'ABC User',
    email: 'abc@email.com',
    phone: '+8801748732787',
    avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
  );
}
