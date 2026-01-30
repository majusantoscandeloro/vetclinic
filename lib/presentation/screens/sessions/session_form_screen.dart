import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/session.dart';
import '../../providers/session_provider.dart';

class SessionFormScreen extends StatefulWidget {
  final int petId;
  final Session? session;

  const SessionFormScreen({super.key, required this.petId, this.session});

  @override
  State<SessionFormScreen> createState() => _SessionFormScreenState();
}

class _SessionFormScreenState extends State<SessionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _professionalController = TextEditingController();
  final _complaintController = TextEditingController();
  final _conductController = TextEditingController();
  final _exercisesController = TextEditingController();
  final _notesController = TextEditingController();
  
  DateTime _selectedDateTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.session != null) {
      _loadSessionData();
    }
  }

  void _loadSessionData() {
    final session = widget.session!;
    _professionalController.text = session.professional;
    _complaintController.text = session.complaint;
    _conductController.text = session.conduct;
    _exercisesController.text = session.exercisesPerformed ?? '';
    _notesController.text = session.notes ?? '';
    _selectedDateTime = session.dateTime;
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    
    if (date != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
      );
      
      if (time != null) {
        setState(() {
          _selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  Future<void> _saveSession() async {
    if (!_formKey.currentState!.validate()) return;

    final session = Session(
      id: widget.session?.id,
      petId: widget.petId,
      dateTime: _selectedDateTime,
      professional: _professionalController.text,
      complaint: _complaintController.text,
      conduct: _conductController.text,
      exercisesPerformed: _exercisesController.text.isEmpty 
          ? null 
          : _exercisesController.text,
      notes: _notesController.text.isEmpty 
          ? null 
          : _notesController.text,
    );

    final success = widget.session == null
        ? await context.read<SessionProvider>().addSession(session)
        : await context.read<SessionProvider>().updateSession(session);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.successSaved)),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.session == null 
            ? AppStrings.newSession 
            : AppStrings.editSession),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              title: const Text(AppStrings.dateTime),
              subtitle: Text(
                '${_selectedDateTime.day}/${_selectedDateTime.month}/${_selectedDateTime.year} '
                '${_selectedDateTime.hour}:${_selectedDateTime.minute.toString().padLeft(2, '0')}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectDateTime,
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _professionalController,
              decoration: const InputDecoration(
                labelText: AppStrings.professional,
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
              controller: _complaintController,
              decoration: const InputDecoration(
                labelText: AppStrings.complaint,
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _conductController,
              decoration: const InputDecoration(
                labelText: AppStrings.conduct,
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo obrigatório';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _exercisesController,
              decoration: const InputDecoration(
                labelText: AppStrings.exercisesPerformed,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: AppStrings.notes,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: _saveSession,
              child: const Text(AppStrings.save),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _professionalController.dispose();
    _complaintController.dispose();
    _conductController.dispose();
    _exercisesController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
