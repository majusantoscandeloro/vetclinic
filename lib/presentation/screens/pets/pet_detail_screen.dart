import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/pet.dart';
import '../../providers/pet_provider.dart';
import '../../providers/session_provider.dart';
import '../../providers/medication_provider.dart';
import '../../providers/vaccine_provider.dart';
import 'pet_form_screen.dart';
import '../sessions/session_form_screen.dart';

class PetDetailScreen extends StatefulWidget {
  final int petId;

  const PetDetailScreen({super.key, required this.petId});

  @override
  State<PetDetailScreen> createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends State<PetDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Pet? _pet;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadPet();
  }

  Future<void> _loadPet() async {
    final pet = await context.read<PetProvider>().getPetById(widget.petId);
    setState(() {
      _pet = pet;
    });
    
    if (pet != null) {
      context.read<SessionProvider>().loadSessionsByPetId(widget.petId);
      context.read<MedicationProvider>().loadMedicationsByPetId(widget.petId);
      context.read<VaccineProvider>().loadVaccinesByPetId(widget.petId);
    }
  }

  Future<void> _deletePet() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteConfirmTitle),
        content: const Text(AppStrings.deletePetMessage),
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

    if (confirmed == true && mounted) {
      final success = await context.read<PetProvider>().deletePet(widget.petId);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.successDeleted)),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_pet == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_pet!.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => PetFormScreen(pet: _pet),
                ),
              ).then((_) => _loadPet());
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  AppStrings.delete,
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'delete') {
                _deletePet();
              }
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: AppStrings.medicalRecord),
            Tab(text: AppStrings.medications),
            Tab(text: AppStrings.vaccines),
            Tab(text: AppStrings.exercises),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _MedicalRecordTab(petId: widget.petId),
          _MedicationsTab(petId: widget.petId),
          _VaccinesTab(petId: widget.petId),
          _ExercisesTab(petId: widget.petId),
        ],
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => SessionFormScreen(petId: widget.petId),
                  ),
                ).then((_) => _loadPet());
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

class _MedicalRecordTab extends StatelessWidget {
  final int petId;

  const _MedicalRecordTab({required this.petId});

  @override
  Widget build(BuildContext context) {
    return Consumer<SessionProvider>(
      builder: (context, sessionProvider, child) {
        if (sessionProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (sessionProvider.sessions.isEmpty) {
          return const Center(
            child: Text(AppStrings.noSessionsYet),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: sessionProvider.sessions.length,
          itemBuilder: (context, index) {
            final session = sessionProvider.sessions[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(session.professional),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(session.complaint),
                    const SizedBox(height: 2),
                    Text(
                      '${session.dateTime.day}/${session.dateTime.month}/${session.dateTime.year}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          },
        );
      },
    );
  }
}

class _MedicationsTab extends StatelessWidget {
  final int petId;

  const _MedicationsTab({required this.petId});

  @override
  Widget build(BuildContext context) {
    return Consumer<MedicationProvider>(
      builder: (context, medicationProvider, child) {
        if (medicationProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (medicationProvider.medications.isEmpty) {
          return const Center(
            child: Text(AppStrings.noMedicationsYet),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: medicationProvider.medications.length,
          itemBuilder: (context, index) {
            final medication = medicationProvider.medications[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(medication.name),
                subtitle: Text('${medication.dose} - ${medication.frequency}'),
                trailing: medication.isActive
                    ? const Icon(Icons.check_circle, color: AppColors.success)
                    : const Icon(Icons.cancel, color: AppColors.textSecondary),
              ),
            );
          },
        );
      },
    );
  }
}

class _VaccinesTab extends StatelessWidget {
  final int petId;

  const _VaccinesTab({required this.petId});

  @override
  Widget build(BuildContext context) {
    return Consumer<VaccineProvider>(
      builder: (context, vaccineProvider, child) {
        if (vaccineProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (vaccineProvider.vaccines.isEmpty) {
          return const Center(
            child: Text(AppStrings.noVaccinesYet),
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
                title: Text(vaccine.name),
                subtitle: Text(
                  'Aplicada em: ${vaccine.appliedDate.day}/${vaccine.appliedDate.month}/${vaccine.appliedDate.year}',
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _ExercisesTab extends StatelessWidget {
  final int petId;

  const _ExercisesTab({required this.petId});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Exercícios do paciente'),
    );
  }
}
