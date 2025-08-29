import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final String? hintText;
  final bool readOnly;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  // Tambahkan properti untuk validasi dan onChanged
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  const CustomInputField({
    super.key,
    required this.label,
    this.hintText,
    this.readOnly = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator, // Tambahkan di constructor
    this.onChanged, // Tambahkan di constructor
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          // Ganti TextField dengan TextFormField
          TextFormField(
            controller: controller,
            readOnly: readOnly,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hintText,
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            // Hubungkan properti validator dan onChanged
            validator: validator,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}