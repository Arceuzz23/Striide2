import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;

  const SearchBarWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF3C3B44),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        cursorColor: Colors.white,
        controller: controller,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontFamily: 'Nunito',
          fontWeight: FontWeight.w400,
        ),
        decoration: const InputDecoration(
          fillColor: Colors.transparent,
          hintText: 'Start typing to search users..',
          hintStyle: TextStyle(
            color: Color(0xFF9CA3AF),
            fontSize: 16,
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w400,
          ),
          suffixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF), size: 20),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF9e88b2)),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}
