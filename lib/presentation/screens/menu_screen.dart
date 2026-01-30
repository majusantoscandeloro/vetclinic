import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import 'pets/pet_list_screen.dart';
import 'exercises/exercise_list_screen.dart';
import 'medications/select_pet_medication_screen.dart';
import 'vaccines/select_pet_vaccine_screen.dart';
import 'role_selection_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Seção: Gestão de Pacientes
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Text(
              'GESTÃO DE PACIENTES',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          _MenuCard(
            icon: Icons.pets,
            title: AppStrings.pets,
            subtitle: 'Cadastro e gestão de pacientes',
            color: AppColors.primary,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const PetListScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          
          // Seção: Tratamentos
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            child: Text(
              'TRATAMENTOS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          _MenuCard(
            icon: Icons.fitness_center,
            title: AppStrings.exercises,
            subtitle: 'Biblioteca de exercícios',
            color: AppColors.primary,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ExerciseListScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _MenuCard(
            icon: Icons.medication,
            title: AppStrings.medications,
            subtitle: 'Controle de medicações',
            color: AppColors.primary,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SelectPetMedicationScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _MenuCard(
            icon: Icons.vaccines,
            title: AppStrings.vaccines,
            subtitle: 'Carteira de vacinação',
            color: AppColors.primary,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SelectPetVaccineScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          
          // Seção: Sistema
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            child: Text(
              'SISTEMA',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          _MenuCard(
            icon: Icons.notifications,
            title: 'Notificações',
            subtitle: 'Gerenciar lembretes e alertas',
            color: AppColors.primary,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Em desenvolvimento')),
              );
            },
          ),
          const SizedBox(height: 12),
          _MenuCard(
            icon: Icons.settings,
            title: 'Configurações',
            subtitle: 'Ajustes do aplicativo',
            color: AppColors.primary,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Em desenvolvimento')),
              );
            },
          ),
          const SizedBox(height: 12),
          _MenuCard(
            icon: Icons.info_outline,
            title: 'Sobre',
            subtitle: 'Versão 1.0.0 - Informações do app',
            color: AppColors.primary,
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: AppStrings.appName,
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2026 FisiatriaVet\nCentro de reabilitação animal',
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'Aplicativo para gerenciamento de clínicas de fisiatria veterinária.',
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          _MenuCard(
            icon: Icons.logout,
            title: 'Sair',
            subtitle: 'Voltar à tela inicial',
            color: AppColors.error,
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
                (route) => false,
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
