import 'package:flutter/material.dart';
import 'package:gr_pr/core/theme.dart';
import 'package:gr_pr/screens/weather_conditions_screen.dart';
import 'package:gr_pr/screens/maintenance_23.dart';
import 'package:gr_pr/screens/profile_screen_30.dart';
import 'package:gr_pr/screens/edit_profile_screen_31.dart';
import 'package:gr_pr/screens/settings_screen_34.dart';
import 'package:gr_pr/screens/cart_screen_24.dart';
import 'package:gr_pr/screens/order_confirmation_screen_27.dart';
import 'package:gr_pr/screens/rating_screen_37.dart';
import 'package:gr_pr/screens/help_screen_35.dart';
import 'package:gr_pr/core/user_provider.dart';
import 'package:lucide_icons/lucide_icons.dart';

void main() {
  runApp(const GrPrApp());
}

final themeNotifier = ValueNotifier<ThemeMode>(ThemeMode.dark);

class GrPrApp extends StatelessWidget {
  const GrPrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([themeNotifier, userProvider]),
      builder: (context, _) {
        return MaterialApp(
          title: 'GrPr Car Service',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeNotifier.value,
          initialRoute: '/',
          routes: {
            '/': (context) => const MainMenuScreen(),
            '/weather': (context) => const WeatherConditionsScreen(),
            '/maintenance': (context) => const MaintenanceScreen(),
            '/profile': (context) => const ProfileScreen(),
            '/edit_profile': (context) => const EditProfileScreen(),
            '/settings': (context) => const SettingsScreen(),
            '/cart': (context) => const CartScreen(),
            '/order_confirmation': (context) => const OrderConfirmationScreen(),
            '/rating': (context) => const RatingScreen(),
            '/help': (context) => const HelpScreen(),
          },
        );
      },
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Main Menu',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Welcome back to GrPr',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                delegate: SliverChildListDelegate([
                  _buildMenuCard(
                    context,
                    'Weather',
                    LucideIcons.cloudSun,
                    '/weather',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'Maintenance',
                    LucideIcons.wrench,
                    '/maintenance',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'Profile',
                    LucideIcons.user,
                    '/profile',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'My Cart',
                    LucideIcons.shoppingCart,
                    '/cart',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'Settings',
                    LucideIcons.settings,
                    '/settings',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'Help & FAQ',
                    LucideIcons.helpCircle,
                    '/help',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'Service Rating',
                    LucideIcons.star,
                    '/rating',
                    isDark,
                  ),
                  _buildMenuCard(
                    context,
                    'Payments',
                    LucideIcons.creditCard,
                    '/order_confirmation',
                    isDark,
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    IconData icon,
    String route,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.cardBg : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          boxShadow: isDark
              ? []
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppTheme.primary, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
