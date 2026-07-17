import 'package:aas_paas/tabs/account_tab.dart';
import 'package:aas_paas/tabs/home_tab.dart';
import 'package:aas_paas/tabs/orders_tab.dart';
import 'package:aas_paas/tabs/search_tab.dart';
import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;
  List tabs = [HomeTab(), SearchTab(), OrdersTab(), AccountTab()];

  // btmm btns list
  List<Map<String, dynamic>> navBtn = [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.search, 'label': 'Search'},
    {'icon': Icons.shopping_bag_outlined, 'label': 'Orders'},
    {'icon': Icons.person_outline, 'label': 'Account'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: tabs[selectedTab],
      bottomNavigationBar: Container(
        //padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        padding: EdgeInsets.only(left: 12, right: 12, top: 10, bottom: 20),
        decoration: BoxDecoration(color: Colors.white),
        child: SafeArea(
          top: false,
          child: Row(
            children: List.generate(navBtn.length, (index) {
              return Expanded(child: navButton(index));
            }),
          ),
        ),
      ),
    );
  }

  // nav button widget
  Widget navButton(int index) {
    bool isSelected = selectedTab == index;
    final items = navBtn[index];
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.darkGreen : Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              items['icon'],
              size: 22,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            Text(
              items['label'],
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
