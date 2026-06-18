import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocialIcons extends StatelessWidget {
  final VoidCallback onLinkedIn;
  final VoidCallback onGitHub;

  const SocialIcons({
    super.key,
    required this.onLinkedIn,
    required this.onGitHub,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.linkedin),
          onPressed: onLinkedIn,
        ),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.github),
          onPressed: onGitHub,
        ),
      ],
    );
  }
}
