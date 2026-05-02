import 'package:flutter/material.dart';
import 'package:gr_pr/core/theme.dart';
import 'package:gr_pr/core/user_provider.dart';
import 'package:gr_pr/widgets/custom_text_field.dart';
import 'package:gr_pr/widgets/custom_button.dart';
import 'package:gr_pr/widgets/profile_avatar.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _dobController;
  
  String? _imagePath;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: userProvider.firstName);
    _lastNameController = TextEditingController(text: userProvider.lastName);
    _emailController = TextEditingController(text: userProvider.email);
    _phoneController = TextEditingController(text: userProvider.phone);
    _dobController = TextEditingController(text: userProvider.dob);
    _imagePath = userProvider.imagePath;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _imagePath = image.path;
      });
    }
  }

  Future<void> saveProfileChanges() async {
    setState(() => isSaving = true);
    try {
      userProvider.updateProfile(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        dob: _dobController.text,
        imagePath: _imagePath,
      );
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) Navigator.pushReplacementNamed(context, '/profile');
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 120,
        leading: Row(
          children: [
            const SizedBox(width: 8),
            IconButton(
              icon: Icon(LucideIcons.chevronLeft, color: isDark ? Colors.white : Colors.black, size: 18),
              onPressed: () => Navigator.pushReplacementNamed(context, '/profile'),
            ),
            const SizedBox(width: 4),
            Text('Back', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black87)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Edit Profile', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            
             Center(
              child: ProfileAvatar(
                imagePath: _imagePath,
                firstName: _firstNameController.text,
                lastName: _lastNameController.text,
                onTap: _pickImage,
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: const Text('Click to change avatar', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            ),
            const SizedBox(height: 48),
            
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    label: 'First Name',
                    hintText: 'Ahmed',
                    controller: _firstNameController,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTextField(
                    label: 'Last Name',
                    hintText: 'Hassan',
                    controller: _lastNameController,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            CustomTextField(
              label: 'Email',
              hintText: 'email@example.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            CustomTextField(
              label: 'Phone Number',
              hintText: '+20...',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),
            CustomTextField(
              label: 'Date of Birth',
              hintText: 'DD/MM/YYYY',
              controller: _dobController,
              icon: LucideIcons.calendar,
            ),
            const SizedBox(height: 48),
            
            CustomButton(
              text: 'Save Changes',
              isLoading: isSaving,
              onPressed: saveProfileChanges,
            ),
          ],
        ),
      ),
    );
  }
}
