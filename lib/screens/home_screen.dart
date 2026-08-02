import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/date_picker_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/age_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/info_section.dart';
import '../widgets/action_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Header(),
          
                SizedBox(height: 28),
                DatePickerCard(date: "12 July 2003", onTap: () {}),
                const SizedBox(height: 24),
          
                PrimaryButton(title: "Calculate Age", onPressed: () {}),
                const SizedBox(height: 28),
          
                const AgeCard(years: 21, months: 11, days: 2),
                const SizedBox(height: 24),
          
                GridView.count(
                  crossAxisCount: 2,
          
                  shrinkWrap: true,
          
                  physics: const NeverScrollableScrollPhysics(),
          
                  crossAxisSpacing: 16,
          
                  mainAxisSpacing: 16,
          
                  childAspectRatio: 1.35,
          
                  children: const [
                    StatCard(
                      icon: Icons.calendar_today,
                      title: "Total Days",
                      value: "8,370",
                    ),
          
                    StatCard(
                      icon: Icons.access_time,
                      title: "Total Hours",
                      value: "200,880",
                    ),
          
                    StatCard(
                      icon: Icons.date_range,
                      title: "Total Weeks",
                      value: "1,195",
                    ),
          
                    StatCard(
                      icon: Icons.calendar_month,
                      title: "Total Months",
                      value: "275",
                    ),
          
                    StatCard(
                      icon: Icons.schedule,
                      title: "Total Minutes",
                      value: "12.0M",
                    ),
          
                    StatCard(
                      icon: Icons.timer,
                      title: "Total Seconds",
                      value: "723M",
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                const Text(
                  "More Information",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                const InfoSection(),
                const SizedBox(height: 28),

                Row(
                  children: [
                    ActionButton(
                      icon: Icons.share_outlined,
                      title: "Share",
                      onPressed: () {},
                    ),

                    const SizedBox(width: 12),

                    ActionButton(
                      icon: Icons.copy_rounded,
                      title: "Copy",
                      onPressed: () {},
                    ),

                    const SizedBox(width: 12),

                    ActionButton(
                      icon: Icons.refresh_rounded,
                      title: "Reset",
                      onPressed: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
