import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/pet.dart';
import '../../providers/session_provider.dart';

class TutorVisitsScreen extends StatelessWidget {
  final Pet pet;

  const TutorVisitsScreen({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Consumer<SessionProvider>(
      builder: (context, sessProv, _) {
        if (sessProv.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (sessProv.sessions.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.medical_services_outlined, size: 64, color: AppColors.textSecondary.withOpacity(0.5)),
                const SizedBox(height: 16),
                const Text(
                  AppStrings.noVisits,
                  style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: sessProv.sessions.length,
          itemBuilder: (context, index) {
            final s = sessProv.sessions[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                leading: const Icon(Icons.medical_services, color: AppColors.primary),
                title: Text(
                  Formatters.formatDateTime(s.dateTime),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  s.professional,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DetailRow(label: 'Queixa', value: s.complaint),
                        const SizedBox(height: 8),
                        _DetailRow(label: 'Conduta', value: s.conduct),
                        if (s.exercisesPerformed != null && s.exercisesPerformed!.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          _DetailRow(label: 'Exercícios', value: s.exercisesPerformed!),
                        ],
                        if (s.notes != null && s.notes!.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          _DetailRow(label: 'Observações', value: s.notes!),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
