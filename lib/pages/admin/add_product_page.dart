import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  Uint8List? imageBytes;

  final List<String> categories = [
    '',
    'Laptops',
    'Headphones',
    'Mobiles',
    'Gaming Controller',
    'Earbuds',
    'Television',
  ];
  String? selectedCategory;

  @override
  void initState() {
    super.initState();
    selectedCategory = categories.first;
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    quantityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController startdateController = TextEditingController();
  final TextEditingController categoriesController = TextEditingController();
  final TextEditingController endateController = TextEditingController();

  String? image;
  bool isSelect = true;

  void imagePicker() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        imageBytes = bytes;
      });
    }
  }

  addProduct() async {
    if (nameController.text.isEmpty || priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill in all required fields!")),
      );
      return;
    }

    if (imageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select a product image!")),
      );
      return;
    }

    try {
      final ref = FirebaseStorage.instance.ref().child(
        "product_images/${DateTime.now().microsecondsSinceEpoch}.jpg",
      );
      await ref.putData(imageBytes!);
      final imageUrl = await ref.getDownloadURL();

      final Map<String, dynamic> productData = {
        "name": nameController.text.trim(),
        "description": descriptionController.text.trim(),
        "quantity": quantityController.text.trim(),
        "price": priceController.text.trim(),
        "favourites" : [],
        "category": selectedCategory,
        "imageUrl": imageUrl,
        "TimeStamp": Timestamp.now(),
      };

      if (isSelect) {
        productData["discount"] = discountController.text.trim();
        productData["startdate"] = startdateController.text.trim();
        productData["enddate"] = endateController.text.trim();
      }


      final docRef = await FirebaseFirestore.instance
          .collection("products")
          .add(productData);


      await docRef.update({"id": docRef.id});

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Product Uploaded Successfully!")),
      );


      setState(() {
        imageBytes = null;
        nameController.clear();
        descriptionController.clear();
        quantityController.clear();
        priceController.clear();
        discountController.clear();
        startdateController.clear();
        endateController.clear();
        selectedCategory = categories.first;
        isSelect = true;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error uploading product: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      appBar: AppBar(
        backgroundColor: Color(0xff3e82ff),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text("Add Products", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 14, top: 20),
              child: Container(
                height: 280,
                width: 330,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Color(0xffF9FAFB),
                ),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        imagePicker();
                      },
                      child:
                          imageBytes == null
                              ? Container(
                                height: 250,
                                width: 320,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: Colors.blue.shade100,
                                ),
                                child: Icon(
                                  Icons.add_a_photo_sharp,
                                  size: 40,
                                  color: Colors.black,
                                ),
                              )
                              : Container(
                                height: 250,
                                width: 320,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  image: DecorationImage(
                                    image: MemoryImage(imageBytes!),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Container(
                height: 730,
                width: 330,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 15),
                    productForm(
                      controller: nameController,
                      icons: Icons.person,
                      text: "Name",
                      keyboardType: TextInputType.name,
                    ),
                    SizedBox(height: 25),
                    productForm(
                      controller: descriptionController,
                      icons: Icons.description,
                      text: "Description",
                      keyboardType: TextInputType.multiline,
                    ),
                    SizedBox(height: 25),
                    productForm(
                      controller: quantityController,
                      icons: Icons.shopping_cart_outlined,
                      text: "Quantity",
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 25),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: DropdownButtonFormField<String>(
                        value: selectedCategory,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.category,
                            color: Colors.black54,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          labelText: "Select Category",
                          labelStyle: TextStyle(
                            fontSize: 20,
                            color: Colors.black87,
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 15.0),
                        ),
                        items:
                            categories.map((String category) {
                              return DropdownMenuItem<String>(
                                value: category,
                                child: Text(
                                  category,
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black87,
                                  ),
                                ),
                              );
                            }).toList(),
                        onChanged: (String? newValue) {
                          selectedCategory = newValue;
                        },
                        dropdownColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 25),
                    productForm(
                      controller: priceController,
                      icons: Icons.attach_money,
                      text: "Price",
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 25),
                    Row(
                      children: [
                        Checkbox(
                          activeColor: Colors.black54,
                          value: isSelect,
                          onChanged: (value) {
                            setState(() {
                              isSelect = !isSelect;
                            });
                          },
                        ),
                        Text(
                          "Discount",
                          style: TextStyle(fontSize: 20, color: Colors.black87),
                        ),
                      ],
                    ),
                    if (isSelect == true)
                      Column(
                        children: [
                          SizedBox(height: 25),
                          productForm(
                            controller: discountController,
                            icons: Icons.discount,
                            text: "Discount",
                            keyboardType: TextInputType.number,
                          ),
                          SizedBox(height: 25),
                          productForm(
                            controller: startdateController,
                            icons: Icons.date_range,
                            text: "Starting Date",
                            keyboardType: TextInputType.datetime,
                          ),
                          SizedBox(height: 25),
                          productForm(
                            controller: endateController,
                            icons: Icons.date_range,
                            text: "Ending Date",
                            keyboardType: TextInputType.datetime,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 10),
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        backgroundColor: Color(0xffF9FAFB),
                        title: Text(
                          "Are you Sure?",
                          style: TextStyle(fontSize: 26),
                        ),
                        content: Text(
                          "You want to Add Product",
                          style: TextStyle(fontSize: 18),
                        ),
                        actions: [
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.green.shade100,
                            ),
                            onPressed: () {
                              addProduct();
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Yes",
                              style: TextStyle(color: Colors.green),
                            ),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.red.shade100,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "No",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  fixedSize: Size.fromWidth(330),
                  backgroundColor: Color(0xff2489fe),
                ),
                child: Text(
                  "Add Product",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextFormField productForm({
    required TextEditingController controller,
    required IconData icons,
    required String text,
    required TextInputType keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      cursorColor: Colors.black87,
      decoration: InputDecoration(
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        border: OutlineInputBorder(),
        prefixIcon: Icon(icons, color: Colors.black54),
        labelText: text,
        labelStyle: TextStyle(fontSize: 20, color: Colors.black87),
        filled: true,
        fillColor: Colors.white,
      ),
      keyboardType: keyboardType,
    );
  }
}
