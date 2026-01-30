import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/exercise.dart';
import '../../providers/exercise_provider.dart';

class ExerciseFormScreen extends StatefulWidget {
  final Exercise? exercise;

  const ExerciseFormScreen({super.key, this.exercise});

  @override
  State<ExerciseFormScreen> createState() => _ExerciseFormScreenState();
}

class _ExerciseFormScreenState extends State<ExerciseFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _objectiveController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _durationController = TextEditingController();
  final _restController = TextEditingController();
  final _precautionsController = TextEditingController();
  final _videoPathController = TextEditingController();
  final _otherCategoryController = TextEditingController();

  static const List<String> _categoryOptions = [
    'Alongamento',
    'Fortaleza',
    'Equilíbrio',
    'Propriocepção',
    'Mobilização',
    'Hidroterapia',
    'Eletroterapia',
    'Termoterapia',
    'Outro',
  ];

  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    if (widget.exercise != null) {
      _loadExerciseData();
    } else {
      _selectedCategory = _categoryOptions.first;
    }
  }

  void _loadExerciseData() {
    final exercise = widget.exercise!;
    _nameController.text = exercise.name;
    _selectedCategory = _categoryOptions.contains(exercise.category)
        ? exercise.category
        : 'Outro';
    if (_selectedCategory == 'Outro') {
      _otherCategoryController.text = exercise.category;
    }
    _objectiveController.text = exercise.objective;
    _instructionsController.text = exercise.instructions;
    _durationController.text = exercise.duration ?? '';
    _restController.text = exercise.rest ?? '';
    _precautionsController.text = exercise.precautions ?? '';
    _videoPathController.text = exercise.videoPath ?? '';
  }

  String get _effectiveCategory {
    if (_selectedCategory == 'Outro') {
      return _otherCategoryController.text.trim();
    }
    return _selectedCategory ?? '';
  }

  Future<void> _saveExercise() async {
    if (_selectedCategory == 'Outro' && _otherCategoryController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe a categoria quando selecionar "Outro"')),
      );
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    final exercise = Exercise(
      id: widget.exercise?.id,
      name: _nameController.text.trim(),
      category: _effectiveCategory,
      objective: _objectiveController.text.trim(),
      instructions: _instructionsController.text.trim(),
      duration: _durationController.text.trim().isEmpty
          ? null
          : _durationController.text.trim(),
      rest: _restController.text.trim().isEmpty
          ? null
          : _restController.text.trim(),
      precautions: _precautionsController.text.trim().isEmpty
          ? null
          : _precautionsController.text.trim(),
      videoPath: _videoPathController.text.trim().isEmpty
          ? null
          : _videoPathController.text.trim(),
    );

    final success = widget.exercise == null
        ? await context.read<ExerciseProvider>().addExercise(exercise)
        : await context.read<ExerciseProvider>().updateExercise(exercise);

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
          widget.exercise == null ? AppStrings.newExercise : AppStrings.editExercise,
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: AppStrings.exerciseName,
                hintText: 'Ex: Caminhada em esteira',
                prefixIcon: Icon(Icons.fitness_center),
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

            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: AppStrings.category,
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: _categoryOptions
                  .map((cat) => DropdownMenuItem(
                        value: cat,
                        child: Text(cat),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo obrigatório';
                }
                if (value == 'Outro' && _otherCategoryController.text.trim().isEmpty) {
                  return 'Informe a categoria';
                }
                return null;
              },
            ),
            if (_selectedCategory == 'Outro') ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _otherCategoryController,
                decoration: const InputDecoration(
                  labelText: 'Especificar categoria',
                  prefixIcon: Icon(Icons.edit_outlined),
                ),
                textCapitalization: TextCapitalization.words,
                onChanged: (_) => setState(() {}),
              ),
            ],
            const SizedBox(height: 16),

            TextFormField(
              controller: _objectiveController,
              decoration: const InputDecoration(
                labelText: AppStrings.objective,
                hintText: 'Ex: Melhorar amplitude de movimento',
                prefixIcon: Icon(Icons.flag_outlined),
              ),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 2,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _instructionsController,
              decoration: const InputDecoration(
                labelText: AppStrings.instructions,
                hintText: 'Descreva como realizar o exercício passo a passo',
                prefixIcon: Icon(Icons.list_alt),
                alignLabelWithHint: true,
              ),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 5,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: AppStrings.duration,
                hintText: 'Ex: 10 min, 3 séries de 10 repetições',
                prefixIcon: Icon(Icons.timer_outlined),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _restController,
              decoration: const InputDecoration(
                labelText: AppStrings.rest,
                hintText: 'Ex: 30 seg entre séries, 1 min de descanso',
                prefixIcon: Icon(Icons.timer),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _precautionsController,
              decoration: const InputDecoration(
                labelText: AppStrings.precautions,
                hintText: 'Cuidados e contraindicações',
                prefixIcon: Icon(Icons.warning_amber_outlined),
                alignLabelWithHint: true,
              ),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _videoPathController,
              decoration: const InputDecoration(
                labelText: '${AppStrings.video} (URL ou caminho)',
                hintText: 'Link ou caminho do vídeo demonstrativo',
                prefixIcon: Icon(Icons.video_library_outlined),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: _saveExercise,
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
    _objectiveController.dispose();
    _instructionsController.dispose();
    _durationController.dispose();
    _restController.dispose();
    _precautionsController.dispose();
    _videoPathController.dispose();
    _otherCategoryController.dispose();
    super.dispose();
  }
}
