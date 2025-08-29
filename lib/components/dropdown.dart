// lib/components/dropdown.dart

import 'package:flutter/material.dart';

class CustomDropdownField extends StatefulWidget {
  final String label;
  final String hintText;
  final List<String> options;
  final TextEditingController? controller;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.hintText,
    required this.options,
    this.controller,
    this.onChanged,
    this.validator,
  });

  @override
  _CustomDropdownFieldState createState() => _CustomDropdownFieldState();
}

class _CustomDropdownFieldState extends State<CustomDropdownField> {
  // Nilai yang dipilih akan diambil dari controller
  String? _selectedItem;

  @override
  void initState() {
    super.initState();
    // Inisialisasi _selectedItem dengan nilai dari controller saat pertama kali dibangun
    _selectedItem = widget.controller?.text;
    // Tambahkan listener agar widget ini dapat merespons perubahan controller
    widget.controller?.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onControllerChanged);
    super.dispose();
  }
  
  // Metode yang akan dipanggil saat controller berubah
  void _onControllerChanged() {
    // Perbarui state jika nilai controller berubah
    if (_selectedItem != widget.controller?.text) {
      setState(() {
        _selectedItem = widget.controller?.text;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              hintText: widget.hintText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            ),
            dropdownColor: Colors.white,
            value: _selectedItem?.isEmpty == true ? null : _selectedItem,
            items: widget.options.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (String? newValue) {
              // Perbarui nilai controller saat dropdown diubah
              if (widget.controller != null) {
                widget.controller!.text = newValue ?? '';
              }
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            validator: widget.validator,
          ),
        ],
      ),
    );
  }
}