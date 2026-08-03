import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'info_tile.dart';

class InfoSection extends StatelessWidget {

  final String nextBirthday;
  final String bornOn;
  final String zodiac;

  const InfoSection({super.key, required this.nextBirthday, required this.bornOn, required this.zodiac});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: AppColors.border),
      ),

      child:  Column(
        children: [
          InfoTile(
            icon: Icons.cake_rounded,
            title: "Next Birthday",
            value: nextBirthday,
          ),

          InfoTile(
            icon: Icons.calendar_today_rounded,
            title: "Born On",
            value: bornOn,
          ),

          InfoTile(icon: Icons.auto_awesome, title: "Zodiac", value: zodiac),

         
        ],
      ),
    );
  }
}
