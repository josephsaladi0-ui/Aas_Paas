import 'package:aas_paas/models/product.dart';
import 'package:aas_paas/providers/cart_provider.dart';
import 'package:aas_paas/screens/order_placed_pop.dart';
import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrderSummaryScreen extends StatefulWidget {
  const OrderSummaryScreen({super.key});

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: EdgeInsets.all(8),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              child: Icon(Icons.arrow_back, color: Colors.black, size: 20),
            ),
          ),
        ),
        title: Text(
          'Order Summary',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ITEMS SECTION - Loop through all cart items
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Items',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.greyText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12),
                  if (cart.items.isEmpty)
                    Text('Your cart is empty')
                  else
                    Column(
                      children: cart.items.map((cartItem) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: [
                              // product image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: cartItem.product.buildImage(
                                  height: 50,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 12),
                              // name and price
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cartItem.product.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      cartItem.product.price,
                                      style: TextStyle(
                                        color: AppColors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // quantity selector
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        context
                                            .read<CartProvider>()
                                            .decreaseQty(cartItem.product);
                                      },
                                      child: Icon(Icons.remove, size: 16),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      cartItem.quantity.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () {
                                        context
                                            .read<CartProvider>()
                                            .increaseQty(cartItem.product);
                                      },
                                      child: Icon(Icons.add, size: 16),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
            SizedBox(height: 10),
            // ADDRESS SECTION (unchanged)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Address',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.greyText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Home',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              '123, MG Road, Sector 12, Karanam...',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.greyText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'CHANGE',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.flag_outlined, size: 20, color: Colors.black),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Landmark',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              'Behind Hanuman Temple',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.greyText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'CHANGE',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.mic, color: AppColors.darkGreen),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Voice Note',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              '00:10',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.greyText,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Text(
                          'ADD',
                          style: TextStyle(
                            color: AppColors.darkGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            // DATE AND COUPON SECTION (unchanged)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 18,
                        color: Colors.black,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '04-02-2026',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '12 Pm To 1 Pm',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.greyText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'CHANGE',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Divider(color: Colors.grey.shade300),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.cancel_outlined,
                        size: 18,
                        color: AppColors.darkGreen,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'No Coupons Applied',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                      Text(
                        'ADD',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            // BOOKING FOR SOMEONE ELSE (unchanged)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Text(
                    'Booking for someone else',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  Text(
                    'Add Details',
                    style: TextStyle(
                      color: AppColors.darkGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            // PAYMENT SUMMARY - Using real cart totals
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment Summary',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12),
                  Divider(color: Colors.grey.shade300),
                  paymentRow('Total Items', cart.totalItemCount.toString()),
                  paymentRow(
                    'Items Total',
                    '₹${cart.totalAmount.toStringAsFixed(2)}',
                  ),
                  paymentRow('Offer Applied', '-₹50'),
                  paymentRow('Taxes And Fees', '₹50'),
                  Divider(color: Colors.grey.shade300),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Ammount To Pay', style: TextStyle(fontSize: 16)),
                      Text(
                        '₹${(cart.totalAmount + 50 - 50).toStringAsFixed(2)}',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            // CANCELLATION POLICY (unchanged)
            Text(
              'Cancellation Policy',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            SizedBox(height: 4),
            Text(
              'Please Double Check Your Order And Address Details. Orders Are Non-Refundable Once Placed.',
              style: TextStyle(fontSize: 12, color: AppColors.greyText),
            ),
            SizedBox(height: 80),
          ],
        ),
      ),
      // PROCEED TO PAY BUTTON
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkGreen,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: () async {
            if (cart.items.isEmpty) return;

            final user = FirebaseAuth.instance.currentUser;
            final userId = user?.uid;
            final userName = user?.displayName ?? 'Guest';

            final userDocRef = FirebaseFirestore.instance
                .collection('users')
                .doc(userId);

            await FirebaseFirestore.instance.runTransaction((
              transaction,
            ) async {
              final userSnapshot = await transaction.get(userDocRef);

              int lastNumber = 0;
              if (userSnapshot.exists) {
                lastNumber =
                    (userSnapshot.data()?['lastOrderNumber'] ?? 0) as int;
              }

              final newNumber = lastNumber + 1;
              final orderCode = 'A${newNumber.toString().padLeft(3, '0')}';

              final newOrderRef = userDocRef
                  .collection('orders')
                  .doc(orderCode);

              transaction.set(userDocRef, {
                'lastOrderNumber': newNumber,
              }, SetOptions(merge: true));

              transaction.set(newOrderRef, {
                'userId': userId,
                'userName': userName,
                'items': cart.items.map((item) {
                  return {
                    'name': item.product.name,
                    'price': item.product.price,
                    'quantity': item.quantity,
                  };
                }).toList(),
                'totalAmount': cart.totalAmount,
                'orderDate': FieldValue.serverTimestamp(),
                'status': 'placed',
              });
            });

            if (context.mounted) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => OrderPlacedPopup(),
              );
            }
          },
          child: Text(
            'Proceed To Pay',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  //payement method
  Widget paymentRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: Colors.black)),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.normal,
              color: AppColors.darkGreen,
            ),
          ),
        ],
      ),
    );
  }
}
