import 'package:flutter/material.dart';
import 'package:location_detector_app/constants/colors/colors.dart';

class PhoneFormField extends StatelessWidget {
  const PhoneFormField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.validator,
    required this.generateCountryFlag,
  });

  final TextEditingController controller;
  final Function(String) onChanged;
  final String? Function(String?) validator;
  final String Function() generateCountryFlag;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: MyColors.blue.withOpacity(0.08),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Text(
                  generateCountryFlag(),
                  style: const TextStyle(fontSize: 22),
                ),
                const SizedBox(width: 8),
                const Text('+20'),
              ],
            ),
          ),

          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.phone,
              validator: validator,
              onChanged: onChanged,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Phone number',
                contentPadding: EdgeInsets.all(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
