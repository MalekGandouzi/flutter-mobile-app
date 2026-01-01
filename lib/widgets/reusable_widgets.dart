import 'package:flutter/material.dart';

Widget buildTextField(String hintText, bool isPassword, TextEditingController controller) {
  return Container(
    child: TextField(
      obscureText: isPassword,  // Controls whether the text is obscured. True for password fields.
      controller: controller,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Color(0xFF6EBF5D), // Green color when the TextField is focused
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10), // Rounded corners for the border
        ),
        hintText: hintText, // Placeholder text
        hintStyle: TextStyle(
          fontSize: 18, // Size of the hint text
          color: Color.fromARGB(255, 165, 165, 165), // Light gray color for hint text
        ),
      ),
      style: TextStyle(
        color: Colors.white, // Text color
        fontSize: 18, // Text size
      ),
    ),
  );
}

