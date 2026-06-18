import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:location_detector_app/constants/colors/colors.dart';

class DrawerWidget extends StatelessWidget {
  final VoidCallback onLogout;
  final VoidCallback onHistory;
  final VoidCallback onLinkedIn;
  final VoidCallback onGitHub;

  const DrawerWidget({
    super.key,
    required this.onLogout,
    required this.onHistory,
    required this.onLinkedIn,
    required this.onGitHub,
  });

  Widget _socialIcon(FaIconData icon, VoidCallback onTap) {
    return IconButton(
      icon: FaIcon(icon, color: MyColors.blue),
      onPressed: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(child: Text("Menu")),

          ListTile(
            leading: const Icon(Icons.history, color: MyColors.blue),
            title: const Text("History"),
            onTap: onHistory,
          ),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: onLogout,
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.only(bottom: 20, left: 20),
            child: Row(
              children: [
                _socialIcon(FontAwesomeIcons.linkedin, onLinkedIn),
                _socialIcon(FontAwesomeIcons.github, onGitHub),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
