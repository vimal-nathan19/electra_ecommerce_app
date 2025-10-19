import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electra/pages/home/home_appbar.dart';
import 'package:electra/pages/home/home_content.dart';
import 'package:electra/pages/home/home_drawer.dart';
import 'package:electra/pages/screens/product_details_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
 const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CarouselController homeCarousel = CarouselController();
  final _advancedDrawerController = AdvancedDrawerController();

  @override
  void dispose() {
    _advancedDrawerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Color> draweGradientColors = [Color(0xff3e82ff), Color(0xff00bcd4)];

    return AdvancedDrawer(
      controller: _advancedDrawerController,
      animationCurve: Curves.fastOutSlowIn,
      animationDuration: Duration(milliseconds: 350),
      backdrop: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.bottomRight,
            transform: GradientRotation(0.2),
            colors: draweGradientColors,
          ),
        ),
      ),
      childDecoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      drawer: HomeDrawer(controller: _advancedDrawerController),
      child: Scaffold(
        backgroundColor: Color(0xffF9FAFB),
        appBar: buildHomeAppBar(_advancedDrawerController),
        body: const HomeContent(),
      ),
    );
  }

  void _handleMenuButtonPressed() {
    _advancedDrawerController.showDrawer();
  }
}

class ProductCard extends StatefulWidget {
  final Map<String, dynamic> productData;
  final String productId;

  const ProductCard({super.key, required this.productData, required this.productId});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavourite = false;

  Map<String, dynamic> cardData(Map<String, dynamic> data) {
    final String priceString = data['price']?.toString() ?? '0';
    final double rawPrice =
        double.tryParse(priceString.replaceAll(',', '')) ?? 0.0;

    final currencyFormatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
    );

    return {
      'imageUrl': data["imageUrl"] ?? 'https://via.placeholder.com/160',
      'name': data["name"] ?? "Product Name",
      'price': currencyFormatter.format(rawPrice),
    };
  }

  @override
  Widget build(BuildContext context) {
    final parsedData = cardData(widget.productData);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return ProductDetailsScreen(product: widget.productId);
            },
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(10),
        height: 160,
        width: 160,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, spreadRadius: 2),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 10, right: 10),
              child: Image.network(
                parsedData["imageUrl"],
                height: 160,
                width: 160,
                fit: BoxFit.contain,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return CircularProgressIndicator();
                },
                errorBuilder:
                    (context, error, stackTrace) =>
                    Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 40, color: Colors.grey
                      ),
                    ),
              ),
            ),
            Positioned(
              left: 20,
              top: 125,
              child: Text(
                parsedData["name"] ?? "",
                style: const TextStyle(fontSize: 20),
              ),
            ),
            Positioned(
              left: 20,
              top: 150,
              child: Text(
                parsedData["price"] ?? "",
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
            Positioned(
                left: 115,
                child: IconButton(
                  onPressed: () async {
                    final userId = FirebaseAuth.instance.currentUser!.uid;
                    final productRef = FirebaseFirestore.instance
                        .collection("products")
                        .doc(
                      widget.productId,
                    );

                    if (isFavourite) {
                      await productRef.update({
                        "favourites": FieldValue.arrayRemove([userId]),
                      });
                    } else {
                      await productRef.update({
                        "favourites": FieldValue.arrayUnion([userId]),
                      });
                    }

                    setState(() {
                      isFavourite = !isFavourite;
                    });
                  },
                  icon: Icon(
                    isFavourite ? Icons.favorite_outlined : Icons
                        .favorite_border,
                    color: isFavourite ? Colors.red : Colors.grey,
                  ),
                )
            ),
          ],
        ),
      ),
    );
  }
}
