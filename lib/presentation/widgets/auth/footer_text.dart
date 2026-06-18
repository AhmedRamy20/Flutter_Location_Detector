import 'package:flutter/material.dart';

class FooterText extends StatelessWidget {
  final VoidCallback onTerms;
  final VoidCallback onPrivacy;

  const FooterText({super.key, required this.onTerms, required this.onPrivacy});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("By continuing you agree to "),
        GestureDetector(
          onTap: onTerms,
          child: const Text("Terms", style: TextStyle(color: Colors.blue)),
        ),
        const Text(" & "),
        GestureDetector(
          onTap: onPrivacy,
          child: const Text("Privacy", style: TextStyle(color: Colors.blue)),
        ),
      ],
    );
  }
}
