import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: TextField(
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
            contentPadding: const EdgeInsets.only(bottom: 8),
          ),
        ),
      ),
    );
  }
}
