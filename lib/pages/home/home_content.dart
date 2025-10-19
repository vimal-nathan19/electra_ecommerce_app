import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:electra/pages/home/home_sreen.dart';
import 'package:flutter/material.dart';


class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(),
          const SizedBox(height: 15),
          _buildBannerCarousel(context),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Trending Electronics", style: TextStyle(fontSize: 28)),
          ),
          _buildTrendingProducts(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      cursorHeight: 20,
      cursorColor: const Color(0xffb1b9c2),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xfff2f5fa),
        prefixIcon: const Icon(Icons.search, color: Color(0xffb1b9c2)),
        hintText: "Search",
        hintStyle: const TextStyle(color: Color(0xffb1b9c2), fontSize: 20),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.only(bottom: 18),
      ),
    );
  }

  Widget _buildBannerCarousel(BuildContext context) {
    return SizedBox(
      height: 250,
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("banners")
            .orderBy("TimeStamp", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No banners found"));

          return CarouselSlider(
            items: docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              return GestureDetector(
                onTap: () => showImageViewer(
                  context,
                  Image.network(data["imageUrl"]).image,
                  swipeDismissible: true,
                  doubleTapZoomable: true,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(data["imageUrl"], fit: BoxFit.cover, width: double.infinity),
                ),
              );
            }).toList(),
            options: CarouselOptions(
              autoPlay: true,
              height: 250,
              viewportFraction: 1.0,
              autoPlayInterval: const Duration(seconds: 4),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendingProducts() {
    return SizedBox(
      height: 200,
      child: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("products")
            .orderBy("TimeStamp", descending: true)
            .limit(5)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final products = snapshot.data!.docs;
          if (products.isEmpty) return const Center(child: Text("No products found"));

          
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final data = products[index].data();
              return ProductCard(productData: data, productId: products[index].id);
            },
          );
        },
      ),
    );
  }
}
