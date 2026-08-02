import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'info_tile.dart';

class InfoSection extends StatelessWidget {
  const InfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: AppColors.border),
      ),

      child: const Column(
        children: [
          InfoTile(
            icon: Icons.cake_rounded,
            title: "Next Birthday",
            value: "125 Days",
          ),

          InfoTile(
            icon: Icons.calendar_today_rounded,
            title: "Born On",
            value: "Saturday",
          ),

          InfoTile(icon: Icons.auto_awesome, title: "Zodiac", value: "Cancer"),

          InfoTile(
            icon: Icons.pets,
            title: "Chinese Zodiac",
            value: "Goat",
            showDivider: false,
          ),
        ],
      ),
    );
  }
}
