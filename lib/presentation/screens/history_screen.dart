import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:langkah_sehat/presentation/providers/activity_provider.dart';
import 'package:langkah_sehat/utils/date_helper.dart';
import 'package:langkah_sehat/core/constants/app_colors.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ActivityProvider>(context);
    final records = provider.getLast7DaysData();

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat 7 Hari Terakhir')),
      body: records.isEmpty
          ? const Center(child: Text('Belum ada data aktivitas.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                final progress = (record.steps / provider.dailyTarget).clamp(0.0, 1.0);
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateHelper.formatDate(record.date),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text('${record.steps} langkah • ${record.minutesActive} menit aktif'),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: progress,
                          backgroundColor: AppColors.background,
                          color: AppColors.primary,
                          minHeight: 6,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}