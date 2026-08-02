import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.menu_rounded)),

        const Spacer(),

        const Text(
          "Age Calculator",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        ),

        const Spacer(),

        IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined)),
      ],
    );
  }
}
