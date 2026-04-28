import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/animations/hero_tags.dart';
import '../../widgets/glass/glass_button.dart';
import '../../widgets/glass/glass_text_field.dart';
import '../../services/auth_service.dart';
import '../../services/image_upload_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _isLoading = true;
  bool _isSaving = false;
  String? _avatarUrl;
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final data = await AuthService.getUserData();
    if (mounted && data != null) {
      setState(() {
        _nameController.text = data['fullName'] ?? '';
        _phoneController.text = data['phone'] ?? '';
        _emailController.text = data['email'] ?? '';
        _avatarUrl = data['avatarUrl'];
        _isLoading = false;
      });
    } else if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _saveProfile() async {
    setState(() => _isSaving = true);
    String? newAvatarUrl = _avatarUrl;

    if (_selectedImage != null) {
      final uploadedUrl = await ImageUploadService.uploadImage(_selectedImage!);
      if (uploadedUrl != null) {
        newAvatarUrl = uploadedUrl;
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to upload image. Please try again.')),
          );
        }
        setState(() => _isSaving = false);
        return;
      }
    }

    final dataToUpdate = {
      'fullName': _nameController.text.trim(),
      'phone': _phoneController.text.trim(),
      'avatarUrl': newAvatarUrl ?? '',
    };

    final success = await AuthService.updateUserData(dataToUpdate);
    setState(() => _isSaving = false);

    if (success && mounted) {
      Navigator.pop(context);
    } else if (!success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update profile.')),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                        const SizedBox(width: 12),
                        Text('Edit Profile', style: AppTextStyles.headlineLarge),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Center(
                      child: Stack(
                        children: [
                          Hero(
                            tag: HeroTags.profileAvatar,
                            child: CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.grey.shade300,
                              backgroundImage: _selectedImage != null
                                  ? FileImage(_selectedImage!)
                                  : (_avatarUrl != null && _avatarUrl!.isNotEmpty
                                      ? CachedNetworkImageProvider(_avatarUrl!) as ImageProvider
                                      : null),
                              child: (_selectedImage == null && (_avatarUrl == null || _avatarUrl!.isEmpty))
                                  ? const Icon(Icons.person, size: 50, color: Colors.grey)
                                  : null,
                            ),
                          ),
                          Positioned(
                            bottom: 0, right: 0,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                width: 32, height: 32,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBlue, shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                                child: const Icon(Icons.camera_alt, color: Colors.white, size: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text('Full Name', style: AppTextStyles.labelMedium),
                    const SizedBox(height: 8),
                    GlassTextField(
                      controller: _nameController,
                      hintText: 'Full Name',
                      prefixIcon: Icons.person_outline,
                    ),
                    const SizedBox(height: 20),
                    Text('Phone Number', style: AppTextStyles.labelMedium),
                    const SizedBox(height: 8),
                    GlassTextField(
                      controller: _phoneController,
                      hintText: 'Phone Number',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 20),
                    Text('Email', style: AppTextStyles.labelMedium),
                    const SizedBox(height: 8),
                    // Make email read-only since it's used for authentication
                    GlassTextField(
                      controller: _emailController,
                      hintText: 'Email',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      readOnly: true,
                    ),
                    const SizedBox(height: 40),
                    _isSaving 
                        ? const Center(child: CircularProgressIndicator())
                        : GlassButton(text: 'Save', onPressed: _saveProfile),
                  ],
                ),
              ),
      ),
    );
  }
}
