import 'package:flutter/material.dart';

class DropDown extends StatelessWidget {
  final Function(String?)? onChanged;
  final String? selectedValue;
  final List<String>? genderOptions;
  final String title;
  const DropDown({
    super.key,
    this.onChanged,
    this.selectedValue,
    this.genderOptions,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: selectedValue,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
            hint: Text(
              "Select gender",
              style: TextStyle(color: Colors.grey[400]),
            ),
            items: (genderOptions ?? [])
                .map(
                  (gender) =>
                      DropdownMenuItem(value: gender, child: Text(gender)),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

