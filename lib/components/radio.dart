import 'package:flutter/material.dart';

class CustomRadioTile<T> extends StatelessWidget {
  // Properti title diubah menjadi opsional
  final String? title;
  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  final double verticalPadding;
  final double fontSize;

  const CustomRadioTile({
    super.key,
    // Properti title tidak lagi required
    this.title,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.verticalPadding = 8.0,
    this.fontSize = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(value),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: verticalPadding),
        child: Row(
          children: [
            Radio<T>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
            ),
            const SizedBox(width: 8),
            // Tampilkan teks hanya jika title tidak null
            if (title != null)
              Text(
                title!,
                style: TextStyle(
                  fontSize: fontSize,
                ),
              ),
          ],
        ),
      ),
    );
  }
}