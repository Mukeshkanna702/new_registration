import 'package:flutter/material.dart';

class AppInputDecoration {
  static InputDecoration build({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      prefixIcon: Icon(icon, color: Colors.blueGrey[700]),
      suffixIcon: suffixIcon,
      labelStyle: TextStyle(color: Colors.blueGrey[700]),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.blueGrey[700]!, width: 2),
      ),
    );
  }
}
