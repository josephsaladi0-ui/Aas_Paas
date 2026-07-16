import 'package:aas_paas/data/mock_data.dart';
import 'package:aas_paas/screens/product_quick_view.dart';

import 'package:aas_paas/screens/store_detail_screen.dart';
import 'package:aas_paas/utils/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aas_paas/models/product.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String selectcategory = 'Groceries';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // top bar
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: AppColors.darkGreen,
                  size: 35,
                ),
                SizedBox(width: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //1st
                    Row(
                      children: [
                        Text(
                          'Home',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: 25,
                          color: Colors.black,
                        ),
                      ],
                    ),
                    SizedBox(height: 1),
                    //2nd
                    Text(
                      'Kovada, Kakinada ',
                      style: TextStyle(color: AppColors.greyText, fontSize: 11),
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.person, color: Colors.black, size: 35),
                SizedBox(width: 8),
              ],
            ),
            SizedBox(height: 20),
            // search bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: AppColors.darkGreen, size: 30),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 27,
                    child: VerticalDivider(
                      color: Colors.grey.shade300,
                      thickness: 1,
                      width: 20,
                    ),
                  ),
                  Icon(Icons.mic, color: AppColors.darkGreen, size: 27),
                ],
              ),
            ),
            SizedBox(height: 16),

            //BANNER CARD
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/banners/B_01.jpg',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            // shop by category
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Shop By Category',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'View All ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.darkGreen,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.darkGreen,
                      decorationThickness: 2.5,
                    ),
                  ),
                ],
              ),
            ),
            // categories
            SizedBox(height: 12),
            SizedBox(
              height: 90,

              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  categoryButton('assets/categories/C_F_01.png', 'Groceries'),
                  categoryButton('assets/categories/C_G_01.png', 'Grains'),
                  categoryButton('assets/categories/C_M_01.png', 'Dairy'),
                  categoryButton('assets/categories/C_V_01.png', 'Vegetables'),
                  categoryButton('assets/categories/C_F_01.png', 'Groceries'),
                  categoryButton('assets/categories/C_G_01.png', 'Grains'),
                ],
              ),
            ),
            // container for selected categoriged button
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  // grociers near
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$selectcategory Near You',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          'View All',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppColors.darkGreen,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.darkGreen,
                            decorationThickness: 2.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  SizedBox(
                    height: 220,
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('products')
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return const Center(child: Text('No products found'));
                        }

                        final products = snapshot.data!.docs.map((doc) {
                          return Product.fromFirestore(
                            doc.data() as Map<String, dynamic>,
                            doc.id,
                          );
                        }).toList();

                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: products.length,
                          itemBuilder: (BuildContext context, int index) {
                            final product = products[index];
                            return Container(
                              width: 140,
                              margin: EdgeInsets.only(right: 14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              padding: EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: product.buildImage(
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    product.name,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    product.unit,
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: AppColors.greyText,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        product.price,
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: AppColors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            builder: (context) =>
                                                ProductQuickView(
                                                  product: product,
                                                ),
                                          );
                                        },
                                        child: Container(
                                          height: 22,
                                          width: 22,
                                          decoration: BoxDecoration(
                                            color: AppColors.darkGreen,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // sores near you
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Stores Near You',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'View All',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.darkGreen,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.darkGreen,
                      decorationThickness: 2.5,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            // store cards builder
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  storeCard(
                    'assets/shops/Shop_organic_01.png',
                    'Shiva Organic Market',
                  ),
                  storeCard(
                    'assets/shops/Shop_dairy_01.png',
                    'Fresh Dairy Store',
                  ),
                  storeCard(
                    'assets/shops/Shop_meat_01.png',
                    'Prime Meat House',
                  ),
                  storeCard(
                    'assets/shops/Shop_veg_01.png',
                    'Green Valley Vegetables',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // for category builder
  Widget categoryButton(String image, String label) {
    bool isSelected = selectcategory == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectcategory = label;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        margin: EdgeInsets.only(right: 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // if selected show tab shape, else transparent
            isSelected
                ? CustomPaint(
                    painter: TabShapePainter(),
                    child: categoryContent(image, label),
                  )
                : categoryContent(image, label),
          ],
        ),
      ),
    );
  }

  // separate content widget
  Widget categoryContent(String image, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipOval(
            child: Image.asset(image, height: 50, width: 50, fit: BoxFit.cover),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // for store card builder

  Widget storeCard(String image, String storeName) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          CustomPageRoute(
            child: StoreDetailScreen(shopImage: image, shopName: storeName),
          ),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
              child: Image.asset(
                image,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          storeName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          //color: AppColors.darkGreen,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          '4.2',
                          style: TextStyle(
                            color: AppColors.darkGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Visit Store ',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.darkGreen,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.darkGreen,
                          decorationThickness: 1.5,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(Icons.arrow_right_alt, size: 30),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// tab shape painter
class TabShapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.fill;

    final path = Path();
    const double r = 16; // top corner radius
    const double cr = 30; // concave corner radius

    path.moveTo(r, 0);
    // top edge
    path.lineTo(size.width - r, 0);
    // top right corner
    path.quadraticBezierTo(size.width, 0, size.width, r);
    // right edge
    path.lineTo(size.width, size.height);
    // bottom right concave curve
    path.quadraticBezierTo(
      size.width,
      size.height + cr,
      size.width + cr,
      size.height + cr,
    );
    // bottom edge — skip, goes outside
    path.lineTo(-cr, size.height + cr);
    // bottom left concave curve
    path.quadraticBezierTo(0, size.height + cr, 0, size.height);
    // left edge
    path.lineTo(0, r);
    // top left corner
    path.quadraticBezierTo(0, 0, r, 0);

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
