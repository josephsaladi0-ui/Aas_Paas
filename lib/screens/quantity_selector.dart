import 'package:aas_paas/utils/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';
import 'package:aas_paas/models/product.dart';
import 'package:aas_paas/screens/product_detail_screen.dart';

class QuantitySelector extends StatefulWidget {
  final Product product;

  const QuantitySelector({super.key, required this.product});

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  bool isAdded = false;
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    if (!isAdded) {
      // Show only "Add to Cart" button
      return Container(
        margin: EdgeInsets.only(bottom: 20),
        width: double.infinity,

        height: 65,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkGreen,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(35),
            ),
          ),
          onPressed: () {
            setState(() {
              isAdded = true;
            });
          },
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add to Cart',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: Colors.white, size: 25),
            ],
          ),
        ),
      );
    } else {
      // Show quantity selector + Cart button
      return Container(
        height: 75,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(width: 1, color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.only(bottom: 20),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Minus button
            GestureDetector(
              onTap: () {
                if (qty > 1) {
                  setState(() {
                    qty--;
                  });
                }
              },
              child: Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  color: AppColors.darkGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.remove,
                  color: Colors.white,
                  size: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Quantity display
            Text(
              qty.toString(),
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 12),

            // Plus button
            GestureDetector(
              onTap: () {
                setState(() {
                  qty++;
                });
              },
              child: Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  color: AppColors.darkGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Spacer(),

            // Cart button - navigates to Product Detail
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  CustomPageRoute(
                    child: ProductDetailScreen(product: widget.product),
                  ),
                );
              },
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.darkGreen,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.shopping_cart, size: 25, color: Colors.white),
                      SizedBox(width: 25),
                      Text(
                        'Cart',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward, size: 30, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
