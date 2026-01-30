import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/medication.dart';
import '../../../data/models/pet.dart';
import '../../providers/medication_provider.dart';

class TutorMedicationsScreen extends StatefulWidget {
  final Pet pet;

  const TutorMedicationsScreen({super.key, required this.pet});

  @override
  State<TutorMedicationsScreen> createState() => _TutorMedicationsScreenState();
}

class _TutorMedicationsScreenState extends State<TutorMedicationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MedicationProvider>().loadMedicationsByPetId(widget.pet.id!);
    });
  }

  Future<void> _markAsTaken(Medication medication) async {
    if (medication.id == null) return;
    final success = await context.read<MedicationProvider>().addHistory(
      MedicationHistory(
        medicationId: medication.id!,
        takenAt: DateTime.now(),
      ),
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? AppStrings.medicationTakenRegistered : AppStrings.errorOccurred),
          backgroundColor: success ? AppColors.success : AppColors.error,
        ),
      );
    }
  }

  static bool _isMedicationActiveToday(DateTime now, Medication m) {
    final today = DateTime(now.year, now.month, now.day);
    final startDateOnly = DateTime(m.startDate.year, m.startDate.month, m.startDate.day);
    final endDateOnly = DateTime(m.endDate.year, m.endDate.month, m.endDate.day);
    return m.isActive &&
        !startDateOnly.isAfter(today) &&
        !endDateOnly.isBefore(today);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Consumer<MedicationProvider>(
      builder: (context, medProv, _) {
        if (medProv.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final activeMeds = medProv.medications
            .where((m) => _isMedicationActiveToday(now, m))
            .toList();

        if (activeMeds.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.medication_outlined, size: 64, color: AppColors.textSecondary.withOpacity(0.5)),
                const SizedBox(height: 16),
                const Text(
                  AppStrings.noMedications,
                  style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: activeMeds.length,
          itemBuilder: (context, index) {
            final m = activeMeds[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.medication, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                m.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${m.dose} • ${m.frequency}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              Text(
                                'Horários: ${m.schedule.join(", ")}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _markAsTaken(m),
                        icon: const Icon(Icons.check_circle_outline, size: 20),
                        label: const Text(AppStrings.markAsTaken),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.primary),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
