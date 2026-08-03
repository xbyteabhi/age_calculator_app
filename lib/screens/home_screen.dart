import 'package:age_calculator_app/models/age_result.dart';
import 'package:age_calculator_app/services/age_calculator.dart';
import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/date_picker_card.dart';
import '../widgets/age_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/info_section.dart';
import '../widgets/action_button.dart';
import 'package:intl/intl.dart';
import '../services/birthday_service.dart';
import '../services/zodiac_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool hasSelectedDate = false;
  // DateTime birthDate = DateTime(2002, 03, 15); //yyyy/mm/dd
  DateTime birthDate = DateTime(2025, 08, 06); //yyyy/mm/dd
  AgeResult? result;
  String nextBirthday = "";
  String bornOn = "";
  String zodiac = "";
  String chineseZodiac = "";

  Future<void> _pickDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(1960),
      initialDate: hasSelectedDate ? birthDate : DateTime.now(),
      lastDate: DateTime.now(),
      initialDatePickerMode: DatePickerMode.year,
      initialEntryMode: DatePickerEntryMode.calendar,
    );

    if (!mounted) return;

    if (pickedDate != null) {
      setState(() {
        birthDate = pickedDate;
        hasSelectedDate = true;
      });

      calculate();

      final messenger = ScaffoldMessenger.of(context);
      messenger.hideCurrentSnackBar();

      messenger.showSnackBar(
        SnackBar(
          content: const Text(
            "Age calculated",
            style: TextStyle(
              fontSize: 18,

              // color: Colors.black
            ),
          ),
          behavior: SnackBarBehavior.floating,
          // backgroundColor: const Color.fromARGB(50, 104, 58, 183),
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    } else {
      birthDate = DateTime.now();
    }
  }

  void calculate() {
    result = AgeCalculator.calculate(birthDate);
    nextBirthday = BirthdayService.getNextBirthday(birthDate);

    bornOn = DayoftheWeek.getWeekday(birthDate);

    zodiac = ZodiacService.getZodiac(birthDate);

  }

  @override
  void initState() {
    super.initState();
    calculate();
  }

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

                DatePickerCard(
                  date: !hasSelectedDate
                      ? "${DateFormat('dd/MM/yyyy').format(birthDate)} (Select Date)"
                      : DateFormat('dd/MM/yyyy').format(birthDate),
                  onTap: () {
                    _pickDate();
                  },
                ),

                const SizedBox(height: 16),

                // PrimaryButton(title: "Calculate Age", onPressed: calculate),

                // const SizedBox(height: 28),

                AgeCard(
                  years: result?.years ?? 0,
                  months: result?.months ?? 0,
                  days: result?.days ?? 0,
                ),

                const SizedBox(height: 12),

                GridView.count(
                  crossAxisCount: 2,

                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  crossAxisSpacing: 16,

                  mainAxisSpacing: 12,

                  childAspectRatio: 1.45,

                  children: [
                    StatCard(
                      icon: Icons.calendar_today,
                      title: "Total Days",
                      value: "${result?.totalDays ?? 0}",
                    ),

                    StatCard(
                      icon: Icons.access_time,
                      title: "Total Hours",
                      value: "${result?.totalHours ?? 0}",
                    ),

                    StatCard(
                      icon: Icons.date_range,
                      title: "Total Weeks",
                      value: "${result?.totalWeeks ?? 0}",
                    ),

                    StatCard(
                      icon: Icons.calendar_month,
                      title: "Total Months",
                      value: "${result?.totalMonths ?? 0}" ,
                    ),

                    StatCard(
                      icon: Icons.schedule,
                      title: "Total Minutes",
                      value: "${result?.totalMinutes ?? 0}",
                    ),

                    StatCard(
                      icon: Icons.timer,
                      title: "Total Seconds",
                      value: "${result?.totalSeconds ?? 0}",
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                const Text(
                  "More Information",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                InfoSection(
                  nextBirthday: nextBirthday,
                  bornOn: bornOn,
                  zodiac: zodiac,
                  
                ),

                const SizedBox(height: 28),

                // Row(
                //   children: [
                //     ActionButton(
                //       icon: Icons.share_outlined,
                //       title: "Share",
                //       onPressed: () {},
                //     ),

                //     const SizedBox(width: 12),

                //     ActionButton(
                //       icon: Icons.copy_rounded,
                //       title: "Copy",
                //       onPressed: () {},
                //     ),

                //     const SizedBox(width: 12),

                //     ActionButton(
                //       icon: Icons.refresh_rounded,
                //       title: "Reset",
                //       onPressed: () {},
                //     ),
                //   ],
                // ),

                // const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
