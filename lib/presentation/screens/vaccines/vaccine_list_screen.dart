import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/pet.dart';
import '../../../data/models/vaccine.dart';
import '../../providers/vaccine_provider.dart';
import 'vaccine_form_screen.dart';

class VaccineListScreen extends StatefulWidget {
  final Pet pet;

  const VaccineListScreen({super.key, required this.pet});

  @override
  State<VaccineListScreen> createState() => _VaccineListScreenState();
}

class _VaccineListScreenState extends State<VaccineListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VaccineProvider>().loadVaccinesByPetId(widget.pet.id!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vacinas • ${widget.pet.name}'),
      ),
      body: Consumer<VaccineProvider>(
        builder: (context, vaccineProvider, child) {
          if (vaccineProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vaccineProvider.vaccines.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.vaccines_outlined,
                    size: 80,
                    color: AppColors.textSecondary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Nenhuma vacina registrada para este paciente',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: vaccineProvider.vaccines.length,
            itemBuilder: (context, index) {
              final vaccine = vaccineProvider.vaccines[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(
                    Icons.vaccines,
                    color: AppColors.primary,
                  ),
                  title: Text(vaccine.name),
                  subtitle: Text(
                    'Aplicada em ${Formatters.formatDate(vaccine.appliedDate)}'
                    '${vaccine.nextDose != null ? '\nPróxima dose: ${Formatters.formatDate(vaccine.nextDose!)}' : ''}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => VaccineFormScreen(
                          pet: widget.pet,
                          vaccine: vaccine,
                        ),
                      ),
                    );
                  },
                  onLongPress: () => _confirmDelete(context, vaccineProvider, vaccine),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => VaccineFormScreen(pet: widget.pet),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    VaccineProvider vaccineProvider,
    Vaccine vaccine,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteConfirmTitle),
        content: const Text(AppStrings.deleteVaccineMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
    if (confirmed == true && vaccine.id != null && context.mounted) {
      final success = await vaccineProvider.deleteVaccine(
        vaccine.id!,
        vaccine.petId,
      );
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.successDeleted)),
        );
      }
    }
  }
}
