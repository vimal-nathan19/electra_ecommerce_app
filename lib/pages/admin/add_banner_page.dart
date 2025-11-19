import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddBannerPage extends StatefulWidget {
  const AddBannerPage({super.key});

  @override
  State<AddBannerPage> createState() => _AddBannerPageState();
}

class _AddBannerPageState extends State<AddBannerPage> {
  Uint8List? imageBytes;

  String? image;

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

  upload() async {
    String? imageUrl;

    if (imageBytes != null) {
      final ref = FirebaseStorage.instance.ref().child(
        "banner_images/${DateTime.now().microsecondsSinceEpoch}.jpg",
      );

      final _ = await ref.putData(imageBytes!);
      imageUrl = await ref.getDownloadURL();

      await FirebaseFirestore.instance.collection("banners").add({
        "imageUrl": imageUrl,
        "TimeStamp": Timestamp.now(),
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Banner Uploaded Successfully!")));

      setState(() {
        imageBytes = null;
      });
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
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text("Add Banner", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 14, top: 60),
            child: Container(
              height: 400,
              width: 330,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Color(0xffF9FAFB),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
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
          ElevatedButton(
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
                      "Do You Want to Upload?",
                      style: TextStyle(fontSize: 18),
                    ),
                    actions: [
                      TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.green.shade100,
                        ),
                        onPressed: () {
                          upload();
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
                        child: Text("No", style: TextStyle(color: Colors.red)),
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
              fixedSize: Size.fromWidth(320),
              backgroundColor: Color(0xff2489fe),
            ),
            child: Text(
              "Upload Banner",
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
