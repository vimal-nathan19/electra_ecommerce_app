import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electra/pages/screens/product_details_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    // If not signed in, prompt the user to sign in to view favourites
    if (uid == null) {
      return Scaffold(
        backgroundColor: Color(0xffF9FAFB),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color(0xff3e82ff),
          title: Text('Favourites', style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: const Center(child: Text('Please sign in to view favourites')),
      );
    }

    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xff3e82ff),
        title: Text('Favourites', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('products')
            .where("favourites", arrayContains: uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text('No favourites added yet'));
          }
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.9),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = (doc.data() as Map<String, dynamic>?) ?? {};
              return ProductCard(productId: doc, productData: data);
            },
          );
        },
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  // productId may be a QueryDocumentSnapshot or a String id
  final dynamic productId;
  final Map<String, dynamic>? productData;

  const ProductCard({super.key, required this.productId, this.productData});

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
    // Resolve data safely whether productId is a DocumentSnapshot or a String id with productData provided
    Map<String, dynamic> data = {};
    String productIdString = '';

    if (widget.productData != null) {
      data = widget.productData!;
      productIdString = widget.productId is String ? widget.productId as String : '';
    } else if (widget.productId != null) {
      try {
        // Attempt to read as a DocumentSnapshot-like object
        final dyn = widget.productId as dynamic;
        data = (dyn.data() as Map<String, dynamic>?) ?? {};
        productIdString = dyn.id?.toString() ?? '';
      } catch (e) {
        // Fallback: keep data empty and try to use productId as string
        productIdString = widget.productId is String ? widget.productId as String : '';
      }
    }

    final parsedData = cardData(data);


    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return ProductDetailsScreen(product: productIdString);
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
                  return Center(child: CircularProgressIndicator());
                },
                errorBuilder:
                    (context, error, stackTrace) =>
                    Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 40,
                        color: Colors.grey,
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
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () async {
                    await FirebaseFirestore.instance
                        .collection("products")
                        .doc(widget.productId.id)
                        .update({
                      "favourites": FieldValue.arrayRemove(
                          [FirebaseAuth.instance.currentUser!.uid]),
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Removed from favourites")),
                    );
                  },
                )),
          ],
        ),
      ),
    );
  }
}