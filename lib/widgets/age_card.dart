import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AgeCard extends StatelessWidget {
  final int years;
  final int months;
  final int days;

  const AgeCard({
    super.key,
    required this.years,
    required this.months,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: AppColors.border),
      ),

      child: Column(
        children: [
          Text(
            "Your Age",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),

          const SizedBox(height: 28),

          Row(
            children: [
              Expanded(
                child: _AgeItem(value: years.toString(), label: "Years"),
              ),

              _divider(),

              Expanded(
                child: _AgeItem(value: months.toString(), label: "Months"),
              ),

              _divider(),

              Expanded(
                child: _AgeItem(value: days.toString(), label: "Days"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 70, color: AppColors.border);
  }
}

class _AgeItem extends StatelessWidget {
  final String value;
  final String label;

  const _AgeItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 52,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          label,
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
