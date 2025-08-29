import 'package:flutter/material.dart';

class MenuIcon extends StatelessWidget {
  final Widget icon; // Untuk Icon
  final String title;

  const MenuIcon({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: Colors.white,
          child: icon, // icon widget
        ),
        const SizedBox(height: 5),
        Text(
          title,
          textAlign: TextAlign.center,

          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}
