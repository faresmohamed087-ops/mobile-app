import 'package:flutter/material.dart';
import 'package:gr_pr/core/theme.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:gr_pr/widgets/maintenance_category_card.dart';
import 'package:gr_pr/widgets/recommended_product_card.dart';
import 'package:gr_pr/widgets/calendar_strip.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  bool isLoading = false;
  
  List<Map<String, dynamic>> recommendedProducts = [
    {'name': 'Liqui Moly Oil', 'price': 84.00, 'category': 'MAINTENANCE', 'selected': false, 'imagePath': 'assets/images/motor_oil.png'},
    {'name': 'Brake Pads', 'price': 120.00, 'category': 'BRAKING', 'selected': true, 'imagePath': 'assets/images/brake_pads.png'},
  ];

  List<Map<String, dynamic>> categories = [
    {'title': 'Oil Change', 'icon': LucideIcons.fuel, 'price': 40.0, 'selected': false},
    {'title': 'Engine Belts', 'icon': LucideIcons.settings, 'price': 85.0, 'selected': false},
    {'title': 'Tire Rotation', 'icon': LucideIcons.gauge, 'price': 30.0, 'selected': false},
    {'title': 'Brake Service', 'icon': LucideIcons.car, 'price': 60.0, 'selected': false},
  ];

  bool isFullCheckupSelected = false;
  final double fullCheckupPrice = 50.0;

  DateTime currentMonth = DateTime(2023, 10);
  DateTime? selectedDate = DateTime(2023, 10, 18);

  double get estTotal {
    double total = 0;
    
    total += recommendedProducts
        .where((p) => p['selected'] == true)
        .fold(0.0, (sum, p) => sum + p['price']);
        
    total += categories
        .where((c) => c['selected'] == true)
        .fold(0.0, (sum, c) => sum + c['price']);
        
    if (isFullCheckupSelected) {
      total += fullCheckupPrice;
    }
    
    return total;
  }

  void toggleProduct(int index) {
    setState(() {
      recommendedProducts[index]['selected'] = !recommendedProducts[index]['selected'];
    });
  }

  void toggleCategory(int index) {
    setState(() {
      categories[index]['selected'] = !categories[index]['selected'];
      // If a specific category is selected, unselect full checkup
      if (categories[index]['selected']) {
        isFullCheckupSelected = false;
      }
    });
  }

  void toggleFullCheckup() {
    setState(() {
      isFullCheckupSelected = !isFullCheckupSelected;
      // If full checkup is selected, unselect all individual categories
      if (isFullCheckupSelected) {
        for (var category in categories) {
          category['selected'] = false;
        }
      }
    });
  }

  void changeMonth(int delta) {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + delta);
    });
  }

  void _confirmBooking() {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a date for booking.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    if (estTotal == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one service or product.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(LucideIcons.checkCircle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text('Booking Confirmed for \$${estTotal.toStringAsFixed(2)}')),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pushReplacementNamed(context, '/'),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.cardBg : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: Icon(LucideIcons.chevronLeft, color: isDark ? Colors.white : Colors.black, size: 18),
          ),
        ),
        title: const Text('Maintenance', style: TextStyle(fontSize: 18)),
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator()) 
        : SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Maintenance Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    var category = categories[index];
                    return MaintenanceCategoryCard(
                      title: category['title'],
                      icon: category['icon'],
                      price: category['price'],
                      isSelected: category['selected'],
                      isDark: isDark,
                      onTap: () => toggleCategory(index),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildFullCheckupCard(isDark),
                const SizedBox(height: 32),
                const Text('Recommended for Your Vehicle', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: recommendedProducts.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: index == recommendedProducts.length - 1 ? 0 : 16.0),
                        child: RecommendedProductCard(
                          product: recommendedProducts[index],
                          isDark: isDark,
                          onTap: () => toggleProduct(index),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 32),
                const Text('Schedule Date', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                CalendarStrip(
                  isDark: isDark,
                  currentMonth: currentMonth,
                  selectedDate: selectedDate,
                  onMonthChange: changeMonth,
                  onDateSelected: (date) {
                    setState(() {
                      selectedDate = date;
                    });
                  },
                ),
                const SizedBox(height: 32),
                _buildTotalAndBook(isDark),
              ],
            ),
          ),
    );
  }

  Widget _buildFullCheckupCard(bool isDark) {
    return GestureDetector(
      onTap: toggleFullCheckup,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isFullCheckupSelected 
              ? AppTheme.primary.withValues(alpha: 0.1) 
              : (isDark ? AppTheme.cardBg : Colors.white),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: isFullCheckupSelected ? AppTheme.primary : AppTheme.primary.withValues(alpha: 0.5),
            width: isFullCheckupSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(LucideIcons.checkCircle, color: AppTheme.primary, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Full Check-up', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('+\$${fullCheckupPrice.toStringAsFixed(0)}', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isFullCheckupSelected ? AppTheme.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.primary),
              ),
              child: Icon(
                LucideIcons.check, 
                color: isFullCheckupSelected ? Colors.black : Colors.transparent, 
                size: 12
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTotalAndBook(bool isDark) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Est. Total', style: TextStyle(color: AppTheme.textSecondary)),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.0, -0.5),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
              child: Text(
                "\$${estTotal.toStringAsFixed(2)}", 
                key: ValueKey<double>(estTotal),
                style: const TextStyle(color: AppTheme.primary, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            onPressed: _confirmBooking,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
            ),
            child: const Text('CONFIRM BOOKING', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 14)),
          ),
        )
      ],
    );
  }
}
