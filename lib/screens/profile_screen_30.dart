import 'package:flutter/material.dart';
import 'package:gr_pr/core/theme.dart';
import 'package:gr_pr/core/user_provider.dart';
import 'package:gr_pr/widgets/profile_avatar.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    setState(() => isLoading = true);
    try {
      await Future.delayed(const Duration(seconds: 1));
    } finally {
      if (mounted) setState(() => isLoading = false);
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
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            ),
            const SizedBox(width: 4),
            Text('Back', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black87)),
          ],
        ),
      ),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListenableBuilder(
                listenable: userProvider,
                builder: (context, _) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        _buildProfileHeader(isDark),
                        const SizedBox(height: 32),
                        _buildMenuSection(context, isDark),
                        const SizedBox(height: 24),
                        _buildLogoutButton(),
                      ],
                    ),
                  );
                }
              ),
      ),
    );
  }

  Widget _buildProfileHeader(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardBg : Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
        boxShadow: isDark ? [] : [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          ProfileAvatar(
            firstName: userProvider.firstName,
            lastName: userProvider.lastName,
            imagePath: userProvider.imagePath,
            size: 100,
          ),
          const SizedBox(height: 20),
          Text('${userProvider.firstName} ${userProvider.lastName}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(userProvider.email, style: const TextStyle(color: AppTheme.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context, bool isDark) {
    return Column(
      children: [
        _buildMenuItem(LucideIcons.user, 'Edit Profile', isDark, () {
          Navigator.pushReplacementNamed(context, '/edit_profile');
        }),
        _buildMenuItem(LucideIcons.settings, 'Settings', isDark, () {
          Navigator.pushReplacementNamed(context, '/settings');
        }),
        _buildMenuItem(LucideIcons.helpCircle, 'Help & FAQ', isDark, () {
          Navigator.pushReplacementNamed(context, '/help');
        }),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, bool isDark, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardBg : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: AppTheme.primary, size: 20),
        title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
        trailing: const Icon(LucideIcons.chevronRight, color: AppTheme.textSecondary, size: 18),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.error.withValues(alpha: 0.5)),
      ),
      child: TextButton.icon(
        onPressed: () {},
        icon: const Icon(LucideIcons.logOut, color: AppTheme.error, size: 18),
        label: const Text('Logout', style: TextStyle(color: AppTheme.error, fontWeight: FontWeight.bold)),
        style: TextButton.styleFrom(padding: const EdgeInsets.all(16)),
      ),
    );
  }
}
