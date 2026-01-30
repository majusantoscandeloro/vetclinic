import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/pet.dart';
import '../../providers/vaccine_provider.dart';

class TutorVaccinesScreen extends StatelessWidget {
  final Pet pet;

  const TutorVaccinesScreen({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Consumer<VaccineProvider>(
      builder: (context, vacProv, _) {
        if (vacProv.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (vacProv.vaccines.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.vaccines_outlined, size: 64, color: AppColors.textSecondary.withOpacity(0.5)),
                const SizedBox(height: 16),
                const Text(
                  AppStrings.noVaccines,
                  style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: vacProv.vaccines.length,
          itemBuilder: (context, index) {
            final v = vacProv.vaccines[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.vaccines, color: AppColors.primary),
                title: Text(v.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${AppStrings.appliedOn}: ${Formatters.formatDate(v.appliedDate)}'),
                    if (v.nextDose != null)
                      Text(
                        '${AppStrings.nextDoseDate}: ${Formatters.formatDate(v.nextDose!)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    if (v.observations != null && v.observations!.isNotEmpty)
                      Text(
                        v.observations!,
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                  ],
                ),
                isThreeLine: true,
              ),
            );
          },
        );
      },
    );
  }
}
