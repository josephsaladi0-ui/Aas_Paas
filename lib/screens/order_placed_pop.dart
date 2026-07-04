import 'package:aas_paas/screens/order_conform_screen.dart';
import 'package:aas_paas/utils/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';

class OrderPlacedPopup extends StatefulWidget {
  const OrderPlacedPopup({super.key});

  @override
  State<OrderPlacedPopup> createState() => _OrderPlacedPopupState();
}

class _OrderPlacedPopupState extends State<OrderPlacedPopup> {
  @override
  void initState() {
    super.initState();
    // after 5 seconds navigate to order confirmation
    Future.delayed(Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          CustomPageRoute(child: OrderConformScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // green tick circle
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: AppColors.darkGreen,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_circle, color: Colors.white, size: 40),
            ),
            SizedBox(height: 20),

            // order placed text
            Text(
              'Order Placed! 🎉',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),

            // subtitle
            Text(
              'Your order is confirmed and\nbeing prepared',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.greyText),
            ),
            SizedBox(height: 20),

            // order ID box
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'Order ID',
                    style: TextStyle(fontSize: 12, color: AppColors.greyText),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '#ORD-7231',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.orange,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // redirecting text
            Text(
              'Redirecting to tracking...',
              style: TextStyle(fontSize: 12, color: AppColors.greyText),
            ),
          ],
        ),
      ),
    );
  }
}
