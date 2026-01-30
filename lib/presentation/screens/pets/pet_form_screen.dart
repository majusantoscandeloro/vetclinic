import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/viacep_service.dart';
import '../../../core/utils/image_picker_service.dart';
import '../../../data/models/pet.dart';
import '../../providers/pet_provider.dart';

class PetFormScreen extends StatefulWidget {
  final Pet? pet;

  const PetFormScreen({super.key, this.pet});

  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final _nameController = TextEditingController();
  final _speciesController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  final _observationsController = TextEditingController();
  
  final _tutorNameController = TextEditingController();
  final _tutorPhoneController = TextEditingController();
  final _tutorEmailController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _streetController = TextEditingController();
  final _numberController = TextEditingController();
  final _complementController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  
  String _selectedSex = 'M';
  DateTime _selectedBirthDate = DateTime.now();
  String? _photoPath;
  bool _isLoadingAddress = false;

  @override
  void initState() {
    super.initState();
    if (widget.pet != null) {
      _loadPetData();
    }
  }

  void _loadPetData() {
    final pet = widget.pet!;
    _nameController.text = pet.name;
    _speciesController.text = pet.species;
    _breedController.text = pet.breed;
    _selectedSex = pet.sex;
    _selectedBirthDate = pet.birthDate;
    _weightController.text = pet.weight.toString();
    _photoPath = pet.photoPath;
    _observationsController.text = pet.observations ?? '';
    
    _tutorNameController.text = pet.tutorName;
    _tutorPhoneController.text = pet.tutorPhone;
    _tutorEmailController.text = pet.tutorEmail ?? '';
    _zipCodeController.text = pet.zipCode ?? '';
    _streetController.text = pet.street ?? '';
    _numberController.text = pet.number ?? '';
    _complementController.text = pet.complement ?? '';
    _neighborhoodController.text = pet.neighborhood ?? '';
    _cityController.text = pet.city ?? '';
    _stateController.text = pet.state ?? '';
  }

  Future<void> _searchZipCode() async {
    final zipCode = _zipCodeController.text.replaceAll(RegExp(r'[^0-9]'), '');
    
    if (zipCode.length != 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('CEP inválido')),
      );
      return;
    }

    setState(() {
      _isLoadingAddress = true;
    });

    try {
      final address = await ViaCepService.fetchAddress(zipCode);
      
      if (address != null) {
        setState(() {
          _streetController.text = address.street;
          _neighborhoodController.text = address.neighborhood;
          _cityController.text = address.city;
          _stateController.text = address.state;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao buscar CEP: $e')),
      );
    } finally {
      setState(() {
        _isLoadingAddress = false;
      });
    }
  }

  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Câmera'),
              onTap: () async {
                Navigator.pop(context);
                final path = await ImagePickerService.pickImageFromCamera();
                if (path != null) {
                  setState(() {
                    _photoPath = path;
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Galeria'),
              onTap: () async {
                Navigator.pop(context);
                final path = await ImagePickerService.pickImageFromGallery();
                if (path != null) {
                  setState(() {
                    _photoPath = path;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedBirthDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    
    if (picked != null) {
      setState(() {
        _selectedBirthDate = picked;
      });
    }
  }

  Future<void> _savePet() async {
    if (!_formKey.currentState!.validate()) return;

    final pet = Pet(
      id: widget.pet?.id,
      name: _nameController.text,
      species: _speciesController.text,
      breed: _breedController.text,
      sex: _selectedSex,
      birthDate: _selectedBirthDate,
      weight: double.parse(_weightController.text),
      photoPath: _photoPath,
      observations: _observationsController.text.isEmpty 
          ? null 
          : _observationsController.text,
      tutorName: _tutorNameController.text,
      tutorPhone: _tutorPhoneController.text,
      tutorEmail: _tutorEmailController.text.isEmpty 
          ? null 
          : _tutorEmailController.text,
      zipCode: _zipCodeController.text.isEmpty 
          ? null 
          : _zipCodeController.text,
      street: _streetController.text.isEmpty 
          ? null 
          : _streetController.text,
      number: _numberController.text.isEmpty 
          ? null 
          : _numberController.text,
      complement: _complementController.text.isEmpty 
          ? null 
          : _complementController.text,
      neighborhood: _neighborhoodController.text.isEmpty 
          ? null 
          : _neighborhoodController.text,
      city: _cityController.text.isEmpty 
          ? null 
          : _cityController.text,
      state: _stateController.text.isEmpty 
          ? null 
          : _stateController.text,
    );

    final success = widget.pet == null
        ? await context.read<PetProvider>().addPet(pet)
        : await context.read<PetProvider>().updatePet(pet);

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
        title: Text(widget.pet == null ? 'Novo Paciente' : 'Editar Paciente'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Foto
            Center(
              child: GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.cardLight,
                    shape: BoxShape.circle,
                    image: _photoPath != null
                        ? DecorationImage(
                            image: FileImage(File(_photoPath!)),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _photoPath == null
                      ? const Icon(
                          Icons.add_a_photo,
                          size: 40,
                          color: AppColors.textSecondary,
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Dados do Pet
            const Text(
              'Dados do Paciente',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: AppStrings.petName,
                prefixIcon: Icon(Icons.pets),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _speciesController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.species,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Campo obrigatório';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _breedController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.breed,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Campo obrigatório';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: AppStrings.sex,
                    ),
                    initialValue: _selectedSex,
                    items: const [
                      DropdownMenuItem(value: 'M', child: Text(AppStrings.male)),
                      DropdownMenuItem(value: 'F', child: Text(AppStrings.female)),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedSex = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _weightController,
                    decoration: const InputDecoration(
                      labelText: '${AppStrings.weight} (kg)',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: Formatters.weightFormatters(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Campo obrigatório';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              title: const Text(AppStrings.birthDate),
              subtitle: Text(Formatters.formatDate(_selectedBirthDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectDate,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: AppColors.divider),
              ),
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _observationsController,
              decoration: const InputDecoration(
                labelText: AppStrings.observations,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            
            // Dados do Tutor
            const Text(
              'Dados do Tutor',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _tutorNameController,
              decoration: const InputDecoration(
                labelText: AppStrings.tutorName,
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _tutorPhoneController,
              decoration: const InputDecoration(
                labelText: AppStrings.phone,
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                Formatters.phoneFormatter(),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _tutorEmailController,
              decoration: const InputDecoration(
                labelText: AppStrings.email,
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            
            // Endereço
            const Text(
              'Endereço',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _zipCodeController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.zipCode,
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      Formatters.zipCodeFormatter(),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _isLoadingAddress ? null : _searchZipCode,
                  child: _isLoadingAddress
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Buscar'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _streetController,
              decoration: const InputDecoration(
                labelText: AppStrings.street,
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: TextFormField(
                    controller: _numberController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.number,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _complementController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.complement,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _neighborhoodController,
              decoration: const InputDecoration(
                labelText: AppStrings.neighborhood,
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.city,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: TextFormField(
                    controller: _stateController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.state,
                    ),
                    textCapitalization: TextCapitalization.characters,
                    maxLength: 2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            // Botão Salvar
            ElevatedButton(
              onPressed: _savePet,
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
    _speciesController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _observationsController.dispose();
    _tutorNameController.dispose();
    _tutorPhoneController.dispose();
    _tutorEmailController.dispose();
    _zipCodeController.dispose();
    _streetController.dispose();
    _numberController.dispose();
    _complementController.dispose();
    _neighborhoodController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }
}
