import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:langkah_sehat/presentation/providers/activity_provider.dart';
import 'package:langkah_sehat/core/constants/app_colors.dart';

class MotivationBanner extends StatelessWidget {
  const MotivationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ActivityProvider>(context);
    String message;
    Color bgColor;

    if (provider.todaySteps == 0) {
      message = 'Ayo mulai bergerak hari ini! Setiap langkah itu berarti.';
      bgColor = Colors.orange[50].toString() == 'null' ? Colors.orange[100]! : Colors.orange[50]!;
    } else if (provider.progress >= 1.0) {
      message = 'Luar biasa! Kamu sudah capai target hari ini. 👏';
      bgColor = Colors.green[50].toString() == 'null' ? Colors.green[100]! : Colors.green[50]!;
    } else if (provider.progress >= 0.7) {
      message = 'Keren! Kamu hampir capai target. Teruskan! 💪';
      bgColor = Colors.lightBlue[50].toString() == 'null' ? Colors.lightBlue[100]! : Colors.lightBlue[50]!;
    } else {
      message = 'Bagus! Tapi masih bisa lebih banyak lagi. Ayo semangat!';
      bgColor = Colors.yellow[50].toString() == 'null' ? Colors.yellow[100]! : Colors.yellow[50]!;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.favorite, color: AppColors.accent, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}