import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electra/pages/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:readmore/readmore.dart';

class ProductDetailsScreen extends StatefulWidget {
  // final String productId;
  final product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Future<Map<String, dynamic>?> fetchProductDetails() async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('products')
              .doc(widget.product)
              .get();

      return doc.exists ? doc.data() as Map<String, dynamic> : null;
    } catch (e) {
      debugPrint("Error fetching product details for ID ${widget.product}: $e");
      return null;
    }
  }

  String formatPrice(dynamic priceValue) {
    if (priceValue == null) return 'Price not available';
    final price =
        double.tryParse(priceValue.toString().replaceAll(',', '')) ?? 0.0;
    final formatter = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
    return formatter.format(price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9FAFB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xff3e82ff),
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back, color: Colors.white),
        //   onPressed: () => Navigator.pop(context),
        // ),
        title: const Text(
          "Product Details",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      // body: Column(
      //   children: [
      //     Container(
      //       height: 150,width: 150,
      //       decoration: BoxDecoration(
      //         image: DecorationImage(image: NetworkImage(widget.product["imageUrl"]))
      //       ),
      //     )
      //   ],
      // ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: fetchProductDetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xff3e82ff)),
            );
          }

          if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline_outlined,
                    size: 60,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Error: Product not found or failed to load.\nID: ${widget.product}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            );
          }

          final product = snapshot.data!;
          final price = formatPrice(product['price']);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProductImage(product['imageUrl']),
                const SizedBox(height: 20),

                Text(
                  product['name'] ?? 'Untitled Product',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff222a33),
                  ),
                ),
                const SizedBox(height: 10),

                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff3e82ff),
                  ),
                ),
                const SizedBox(height: 10),
                Divider(color: Colors.grey[300]),
                const SizedBox(height: 10),

                const Text(
                  "Product Description",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff222a33),
                  ),
                ),
                const SizedBox(height: 10),

                ReadMoreText(
                  product['description'] ??
                      'No detailed description provided for this product.',
                  trimLines: 3,
                  colorClickableText: const Color(0xff3e82ff),
                  trimMode: TrimMode.Line,
                  trimCollapsedText: 'Read more',
                  trimExpandedText: ' Show less',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                  moreStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff3e82ff),
                  ),
                  lessStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff3e82ff),
                  ),
                ),
                const SizedBox(height: 40),
                _buildActionButtons(context, product),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductImage(String? imageUrl) {
    final String finalImageUrl = imageUrl ?? 'https://via.placeholder.com/400';

    return Center(
      child: Hero(
        tag: imageUrl ?? 'placeholder',
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              finalImageUrl,
              height: 300,
              fit: BoxFit.contain,
              loadingBuilder: (
                BuildContext context,
                Widget child,
                ImageChunkEvent? loadingProgress,
              ) {
                if (loadingProgress == null) {
                  return child;
                }
                return const SizedBox(
                  height: 300,
                  child: Center(
                    child: CircularProgressIndicator(color: Color(0xff3e82ff)),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 300,
                  color: Colors.grey[200],
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    Map<String, dynamic> product,
  ) {
    final String _ = widget.product;
    final String _ = product['name'] ?? 'Untitled Product';
    final double _ =
        double.tryParse(product['price'].toString().replaceAll(',', '')) ?? 0;
    final String _ = product['imageUrl'] ?? 'https://via.placeholder.com/150';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartScreen()),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product['name']} added to cart!')),
                );
              },
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.black,
              ),
              label: const Text(
                "ADD TO CART",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFFD700),
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Processing purchase for ${product['name']}!',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.bolt, color: Colors.white),
              label: const Text(
                "BUY NOW",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff3e82ff),
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
