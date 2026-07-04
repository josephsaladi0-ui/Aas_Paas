import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Orders Tab', style: TextStyle(fontSize: 18, color: AppColors.darkGreen)),
    );
  }
}