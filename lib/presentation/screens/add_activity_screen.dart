import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:langkah_sehat/presentation/providers/activity_provider.dart';
import 'package:langkah_sehat/core/constants/app_colors.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _stepsController = TextEditingController();
  final _minutesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Aktivitas')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _stepsController,
                decoration: const InputDecoration(
                  labelText: 'Jumlah Langkah Hari Ini',
                  hintText: 'Contoh: 3500',
                  prefixIcon: Icon(Icons.directions_walk, color: AppColors.primary),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.trim().isEmpty) return 'Wajib diisi';
                  final num = int.tryParse(value);
                  if (num == null || num < 0) return 'Masukkan angka ≥ 0';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _minutesController,
                decoration: const InputDecoration(
                  labelText: 'Menit Aktif Hari Ini',
                  hintText: 'Contoh: 45',
                  prefixIcon: Icon(Icons.access_time, color: AppColors.primary),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.trim().isEmpty) return 'Wajib diisi';
                  final num = int.tryParse(value);
                  if (num == null || num < 0) return 'Masukkan angka ≥ 0';
                  return null;
                },
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final steps = int.parse(_stepsController.text);
                        final minutes = int.parse(_minutesController.text);
                        final provider = Provider.of<ActivityProvider>(context, listen: false);
                        provider.saveTodayActivity(steps, minutes).then((_) {
                          Navigator.pop(context);
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Aktivitas berhasil disimpan!')),
                          );
                        });
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error: $e')),
                        );
                      }
                    }
                  },
                  child: const Text('Simpan Aktivitas', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}