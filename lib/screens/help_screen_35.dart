import 'package:flutter/material.dart';
import 'package:gr_pr/core/theme.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  String searchQuery = '';

  final List<Map<String, String>> faqData = [
    {
      'q': 'How do I book a maintenance service?',
      'a':
          'You can book a service by navigating to the "Maintenance" screen, selecting your desired services, picking a date, and tapping "Confirm Booking".',
    },
    {
      'q': 'Can I track my service history?',
      'a':
          'Yes. All past services, invoices, and diagnostic reports are securely saved in your Profile section under "Vehicle History".',
    },
    {
      'q': 'What payment methods do you accept?',
      'a':
          'We accept all major Credit/Debit cards, Digital Wallets,and cash upon service completion.',
    },
    {
      'q': 'How accurate is the live weather and road data?',
      'a':
          'Our app syncs with global APIs and your GPS to provide highly accurate, real-time data including road temperatures and precipitation chances.',
    },
    {
      'q': 'What should I do in case of a roadside emergency?',
      'a':
          'If you face a breakdown, tap the red "Emergency Hotline" button at the bottom of this screen to immediately connect with our 24 hours rescue team.',
    },
    {
      'q': 'Can I change or cancel my booked appointment?',
      'a':
          'Yes, you can modify or cancel any booking up to 24 hours before the scheduled time without any penalty from your orders screen.',
    },
    {
      'q': 'Are the recommended spare parts original?',
      'a':
          'Absolutely. All recommended products and parts displayed in the app are OEM (Original Equipment Manufacturer) certified and come with a warranty.',
    },
  ];

  List<Map<String, String>> get filteredFaqs {
    if (searchQuery.isEmpty) return faqData;
    return faqData.where((faq) {
      return faq['q']!.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  Future<void> _launchWhatsApp() async {
    final whatsappUrl = Uri.parse("whatsapp://send?phone=201061528756");
    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl);
    }
  }

  Future<void> _makeCall() async {
    final callUrl = Uri.parse("tel:01061528756");
    if (await canLaunchUrl(callUrl)) {
      await launchUrl(callUrl);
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
              icon: Icon(
                LucideIcons.chevronLeft,
                color: isDark ? Colors.white : Colors.black,
                size: 18,
              ),
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            ),
            const SizedBox(width: 4),
            Text(
              'Back',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Help & FAQ',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Find answers to common questions',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 32),

            _buildSearchBar(),
            const SizedBox(height: 40),

            const Text(
              'Frequently Asked Questions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            for (var faq in filteredFaqs) _buildFAQItem(faq['q']!, faq['a']!),

            if (filteredFaqs.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    'No answers found.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ),
              ),

            const SizedBox(height: 48),
            const Text(
              'Contact Support',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            _buildContactCard(
              'WhatsApp Support',
              'Chat with our support team',
              'Open WhatsApp',
              LucideIcons.messageCircle,
              AppTheme.primary,
              onTap: _launchWhatsApp,
            ),
            const SizedBox(height: 16),

            _buildContactCard(
              'Emergency Hotline',
              '24 hrs phone support',
              'Call Now',
              LucideIcons.phone,
              AppTheme.error,
              onTap: _makeCall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardBg : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: TextField(
        onChanged: (value) => setState(() => searchQuery = value),
        decoration: InputDecoration(
          icon: const Icon(
            LucideIcons.search,
            color: AppTheme.textSecondary,
            size: 20,
          ),
          hintText: 'Search for help...',
          hintStyle: const TextStyle(color: AppTheme.textSecondary),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardBg : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
        trailing: Icon(
          LucideIcons.chevronDown,
          color: AppTheme.primary,
          size: 18,
        ),
        shape: const RoundedRectangleBorder(side: BorderSide.none),
        childrenPadding: const EdgeInsets.all(20),
        children: [
          Text(
            answer,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(
    String title,
    String subtitle,
    String btnText,
    IconData icon,
    Color color, {
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardBg : Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: color == AppTheme.primary
                    ? Colors.black
                    : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                btnText,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
