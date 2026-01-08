import 'package:flutter/material.dart';
import 'package:langkah_sehat/data/models/activity_record.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:langkah_sehat/presentation/providers/activity_provider.dart';
import 'package:langkah_sehat/presentation/screens/splash_screen.dart';
import 'package:langkah_sehat/core/constants/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ActivityRecordAdapter());
  await Hive.openBox<ActivityRecord>('activity_records');

  runApp(
    ChangeNotifierProvider(
      create: (_) => ActivityProvider(),
      child: const LangkahSehatApp(),
    ),
  );
}

class LangkahSehatApp extends StatelessWidget {
  const LangkahSehatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LangkahSehat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: AppColors.primarySwatch,
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const SplashScreen(),
    );
  }
}