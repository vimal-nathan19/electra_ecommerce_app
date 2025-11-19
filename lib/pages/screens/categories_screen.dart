import 'package:flutter/material.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  List<Map<String, dynamic>> categories = [
    {"url": "assets/images/Laptop.png", "text": "Laptops"},
    {"url": "assets/images/Wireless Headphone.png", "text": "Headphones"},
    {"url": "assets/images/Vivo Y39.png", "text": "Mobiles"},
    {"url": "assets/images/Gaming Controller.png", "text": "Gaming Controller"},
    {"url": "assets/images/URBN Tws (1).png", "text": "Earbuds"},
    {"url": "assets/images/Television.png", "text": "Television"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 28),
                  child: Text(
                    "Shop by \n Categories",
                    style: TextStyle(fontSize: 36),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 160),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.notifications_none_outlined,
                      size: 26,
                      color: Color(0xff222a33),
                    ),
                  ),
                ),
              ],
            ),
            GridView.builder(
              shrinkWrap: true,
              itemCount: categories.length,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                childAspectRatio: 3.5 / 2.5,
                crossAxisSpacing: 0,
                mainAxisSpacing: 15,
              ),
              itemBuilder: (context, index) {
                return gridCategories(data: categories[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Container gridCategories({required data}) {
    return Container(
      // height: 150,
      // width: 150,
      margin: EdgeInsets.only(left: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        // color: data["color"],
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            spreadRadius: 2,
            blurStyle: BlurStyle.normal,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(
            data["url"],
            height: 140,
            width: 140,
            alignment: Alignment.center,
          ),
          Text(
            data["text"],
            style: TextStyle(color: Colors.black, fontSize: 25),
          ),
        ],
      ),
    );
  }
}
