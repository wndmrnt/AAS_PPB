import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:langkah_sehat/presentation/providers/activity_provider.dart';
import 'package:langkah_sehat/presentation/screens/add_activity_screen.dart';
import 'package:langkah_sehat/presentation/screens/history_screen.dart';
import 'package:langkah_sehat/core/constants/app_colors.dart';
import 'package:langkah_sehat/presentation/widgets/motivation_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ActivityProvider>(context, listen: false).loadTodayData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ActivityProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('LangkahSehat'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          provider.loadTodayData();
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const MotivationBanner(),
            const SizedBox(height: 24),

            // Progress Ring + Info
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    '${provider.todaySteps} / ${provider.dailyTarget}',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Langkah Hari Ini',
                    style: TextStyle(color: AppColors.textPrimary.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: provider.progress,
                    backgroundColor: AppColors.background,
                    color: AppColors.primary,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${provider.todayMinutes} menit aktif',
                    style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AddActivityScreen()),
                      ).then((_) => provider.loadTodayData());
                    },
                    icon: const Icon(Icons.edit, color: AppColors.primary),
                    label: const Text('Input Aktivitas', style: TextStyle(color: AppColors.primary)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      final newTarget = (provider.dailyTarget + 1000) % 10000;
                      provider.updateTarget(newTarget == 0 ? 1000 : newTarget);
                    },
                    icon: const Icon(Icons.flag, color: AppColors.accent),
                    label: Text('Target: ${provider.dailyTarget}', style: TextStyle(color: AppColors.accent)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.accent),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}