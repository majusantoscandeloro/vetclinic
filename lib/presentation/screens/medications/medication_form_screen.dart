import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/medication.dart';
import '../../../data/models/pet.dart';
import '../../providers/medication_provider.dart';

class MedicationFormScreen extends StatefulWidget {
  final Pet pet;
  final Medication? medication;

  const MedicationFormScreen({super.key, required this.pet, this.medication});

  @override
  State<MedicationFormScreen> createState() => _MedicationFormScreenState();
}

class _MedicationFormScreenState extends State<MedicationFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _doseController = TextEditingController();
  final _frequencyController = TextEditingController();
  final _scheduleController = TextEditingController();

  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 30));
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    if (widget.medication != null) {
      _loadMedicationData();
    }
  }

  void _loadMedicationData() {
    final m = widget.medication!;
    _nameController.text = m.name;
    _doseController.text = m.dose;
    _frequencyController.text = m.frequency;
    _scheduleController.text = m.schedule.join(', ');
    _startDate = m.startDate;
    _endDate = m.endDate;
    _isActive = m.isActive;
  }

  Future<void> _selectStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _startDate = picked);
    }
  }

  Future<void> _selectEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _endDate = picked);
    }
  }

  List<String> _parseSchedule(String text) {
    return text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  Future<void> _saveMedication() async {
    if (!_formKey.currentState!.validate()) return;

    final schedule = _parseSchedule(_scheduleController.text);
    if (schedule.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe pelo menos um horário')),
      );
      return;
    }

    final medication = Medication(
      id: widget.medication?.id,
      petId: widget.pet.id!,
      name: _nameController.text.trim(),
      dose: _doseController.text.trim(),
      frequency: _frequencyController.text.trim(),
      schedule: schedule,
      startDate: _startDate,
      endDate: _endDate,
      isActive: _isActive,
    );

    final success = widget.medication == null
        ? await context.read<MedicationProvider>().addMedication(medication)
        : await context.read<MedicationProvider>().updateMedication(medication);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.successSaved)),
      );
      Navigator.of(context).pop();
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.errorOccurred)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.medication == null ? AppStrings.newMedication : AppStrings.editMedication,
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              widget.pet.name,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: AppStrings.medicationName,
                hintText: 'Ex: Dipirona, Amoxicilina',
                prefixIcon: Icon(Icons.medication_outlined),
              ),
              textCapitalization: TextCapitalization.words,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _doseController,
              decoration: const InputDecoration(
                labelText: AppStrings.dose,
                hintText: 'Ex: 500mg, 1 comprimido',
                prefixIcon: Icon(Icons.science_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _frequencyController,
              decoration: const InputDecoration(
                labelText: AppStrings.frequency,
                hintText: 'Ex: 2x ao dia, A cada 8 horas',
                prefixIcon: Icon(Icons.schedule),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _scheduleController,
              decoration: const InputDecoration(
                labelText: AppStrings.schedule,
                hintText: 'Ex: 08:00, 20:00',
                prefixIcon: Icon(Icons.access_time),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Campo obrigatório';
                }
                if (_parseSchedule(value).isEmpty) {
                  return 'Informe pelo menos um horário (ex: 08:00, 20:00)';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              title: const Text(AppStrings.startDate),
              subtitle: Text(Formatters.formatDate(_startDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectStartDate,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.divider),
              ),
            ),
            const SizedBox(height: 16),

            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              title: const Text(AppStrings.endDate),
              subtitle: Text(Formatters.formatDate(_endDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectEndDate,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.divider),
              ),
            ),
            const SizedBox(height: 16),

            SwitchListTile(
              title: const Text(AppStrings.active),
              subtitle: Text(_isActive ? 'Medicação ativa' : 'Medicação inativa'),
              value: _isActive,
              onChanged: (value) => setState(() => _isActive = value),
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: _saveMedication,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnPrimary,
              ),
              child: const Text(AppStrings.save),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    _frequencyController.dispose();
    _scheduleController.dispose();
    super.dispose();
  }
}
