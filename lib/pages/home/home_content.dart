import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:electra/pages/screens/favourite_screen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // _buildSearchBar(),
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

  Widget _buildBannerCarousel(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream:
          FirebaseFirestore.instance
              .collection("banners")
              .orderBy("TimeStamp", descending: true)
              .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.green[100]!,
            child: Container(
              height: 250,
              width: double.infinity,
              color: Colors.white,
            ),
          );
        }

        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return const SizedBox(
            height: 250,
            child: Center(child: Text("No banners found")),
          );
        }

        return CarouselSlider(
          items:
              docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;

                return Builder(
                  builder: (BuildContext context) {
                    return GestureDetector(
                      onTap:
                          () => showImageViewer(
                            context,
                            Image.network(data["imageUrl"]).image,
                            swipeDismissible: true,
                            doubleTapZoomable: true,
                          ),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 4.5),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            data["imageUrl"],
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              return progress == null
                                  ? child
                                  : const Center(
                                    child: CircularProgressIndicator(),
                                  );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.error);
                            },
                          ),
                        ),
                      ),
                    );
                  },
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
    );
  }

  Widget _buildTrendingProducts() {
    return SizedBox(
      height: 220,
      child: StreamBuilder(
        stream:
            FirebaseFirestore.instance
                .collection("products")
                .orderBy("TimeStamp", descending: true)
                .limit(5)
                .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
              child: ListView.separated(
                  itemBuilder: (context, index) {
                    return Container(
                      width: 160,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: 3)
            );
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No products found"));
          }

          final products = snapshot.data!.docs;
          return ListView.separated(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final data = products[index].data();
              return ProductCard(
                productData: data,
                productId: products[index].id,
              );
            },
          );
        },
      ),
    );
  }
}
