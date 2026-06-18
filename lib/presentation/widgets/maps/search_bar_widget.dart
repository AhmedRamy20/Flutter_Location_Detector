import 'package:flutter/material.dart';
import 'package:location_detector_app/constants/colors/colors.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool isSearching;
  final ValueChanged<String> onChanged;
  final VoidCallback onCancel;
  final VoidCallback onMenuPressed;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.isSearching,
    required this.onChanged,
    required this.onCancel,
    required this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(12),
          child: IconButton(
            icon: const Icon(Icons.menu, color: MyColors.blue),
            onPressed: onMenuPressed,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: "Search location...",
                prefixIcon: !isSearching
                    ? const Icon(Icons.search, color: MyColors.blue)
                    : null,
                suffixIcon: isSearching
                    ? IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        onPressed: onCancel,
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
