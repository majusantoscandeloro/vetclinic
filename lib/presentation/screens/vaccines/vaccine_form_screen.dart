import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/pet.dart';
import '../../../data/models/vaccine.dart';
import '../../providers/vaccine_provider.dart';

class VaccineFormScreen extends StatefulWidget {
  final Pet pet;
  final Vaccine? vaccine;

  const VaccineFormScreen({super.key, required this.pet, this.vaccine});

  @override
  State<VaccineFormScreen> createState() => _VaccineFormScreenState();
}

class _VaccineFormScreenState extends State<VaccineFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _observationsController = TextEditingController();

  DateTime _appliedDate = DateTime.now();
  DateTime? _nextDose;

  @override
  void initState() {
    super.initState();
    if (widget.vaccine != null) {
      _loadVaccineData();
    }
  }

  void _loadVaccineData() {
    final v = widget.vaccine!;
    _nameController.text = v.name;
    _observationsController.text = v.observations ?? '';
    _appliedDate = v.appliedDate;
    _nextDose = v.nextDose;
  }

  Future<void> _selectAppliedDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _appliedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _appliedDate = picked);
    }
  }

  Future<void> _selectNextDose() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _nextDose ?? _appliedDate.add(const Duration(days: 365)),
      firstDate: _appliedDate,
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) {
      setState(() => _nextDose = picked);
    }
  }

  void _clearNextDose() {
    setState(() => _nextDose = null);
  }

  Future<void> _saveVaccine() async {
    if (!_formKey.currentState!.validate()) return;

    final vaccine = Vaccine(
      id: widget.vaccine?.id,
      petId: widget.pet.id!,
      name: _nameController.text.trim(),
      appliedDate: _appliedDate,
      nextDose: _nextDose,
      observations: _observationsController.text.trim().isEmpty
          ? null
          : _observationsController.text.trim(),
    );

    final success = widget.vaccine == null
        ? await context.read<VaccineProvider>().addVaccine(vaccine)
        : await context.read<VaccineProvider>().updateVaccine(vaccine);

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
          widget.vaccine == null ? AppStrings.newVaccine : AppStrings.editVaccine,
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
                labelText: AppStrings.vaccineName,
                hintText: 'Ex: V10, Antirrábica, Gripe canina',
                prefixIcon: Icon(Icons.vaccines_outlined),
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

            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              title: const Text(AppStrings.appliedDate),
              subtitle: Text(Formatters.formatDate(_appliedDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectAppliedDate,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.divider),
              ),
            ),
            const SizedBox(height: 16),

            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              title: const Text(AppStrings.nextDose),
              subtitle: Text(
                _nextDose != null
                    ? Formatters.formatDate(_nextDose!)
                    : 'Não informada',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_nextDose != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: _clearNextDose,
                      tooltip: 'Remover próxima dose',
                    ),
                  const Icon(Icons.calendar_today),
                ],
              ),
              onTap: _selectNextDose,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.divider),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _observationsController,
              decoration: const InputDecoration(
                labelText: AppStrings.observations,
                hintText: 'Observações sobre a vacina',
                prefixIcon: Icon(Icons.note_outlined),
                alignLabelWithHint: true,
              ),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: _saveVaccine,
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
    _observationsController.dispose();
    super.dispose();
  }
}
