import 'package:aas_paas/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice {
    // Remove rupee symbol and parse just the number
    String priceOnly = product.price.replaceAll('₹', '').trim();
    double parsedPrice = double.tryParse(priceOnly) ?? 0.0;
    return parsedPrice * quantity;
  }
}
