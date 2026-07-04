import 'package:aas_paas/models/product.dart';

class MockData {
  static List<Product> groceries = [
    Product(
      name: 'Amul Tazza Milk',
      price: '₹120',
      unit: '1Ltr',
      image: 'assets/products/P_M_01.png',
    ),
    Product(
      name: 'Eggs 8pcs',
      price: '₹80',
      unit: '8pcs',
      image: 'assets/products/P_E_01.png',
    ),
    Product(
      name: 'Amul Masti Dahi',
      price: '₹40',
      unit: '500g',
      image: 'assets/products/P_yogut_01.png',
    ),
    Product(
      name: 'Britannia Bread',
      price: '₹80',
      unit: '200g',
      image: 'assets/products/P_B_01.png',
    ),
    Product(
      name: 'Oil',
      price: '₹150',
      unit: '1kg',
      image: 'assets/products/P_oil_01.png',
    ),
    Product(
      name: 'Sugar',
      price: '₹55',
      unit: '1kg',
      image: 'assets/products/P_S_01.png',
    ),
  ];
}
