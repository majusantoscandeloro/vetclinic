import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../providers/pet_provider.dart';
import 'pets/pet_list_screen.dart';
import 'exercises/exercise_list_screen.dart';
import 'menu_screen.dart';
import 'medications/select_pet_medication_screen.dart';
import 'vaccines/select_pet_vaccine_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeContentScreen(),
    const PetListScreen(),
    const ExerciseListScreen(),
    const MenuScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: AppStrings.home,
          ),
          BottomNavigationBarItem(
            icon: Consumer<PetProvider>(
              builder: (context, petProvider, child) {
                return FutureBuilder<int>(
                  future: petProvider.getPetCount(),
                  builder: (context, snapshot) {
                    final count = snapshot.data ?? 0;
                    if (count > 0) {
                      return Badge(
                        label: Text('$count'),
                        child: const Icon(Icons.pets_outlined),
                      );
                    }
                    return const Icon(Icons.pets_outlined);
                  },
                );
              },
            ),
            activeIcon: const Icon(Icons.pets),
            label: AppStrings.pets,
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_outlined),
            activeIcon: Icon(Icons.fitness_center),
            label: AppStrings.exercises,
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.menu_outlined),
            activeIcon: Icon(Icons.menu),
            label: 'Menu',
          ),
        ],
      ),
    );
  }
}

class HomeContentScreen extends StatelessWidget {
  const HomeContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.home),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Logo no topo
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/logovet.png',
              height: 100,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            // Grid de cards
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.95,
                children: [
            _HomeCard(
              icon: Icons.pets,
              title: AppStrings.pets,
              subtitle: 'Gerenciar pacientes',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const PetListScreen()),
                );
              },
            ),
            _HomeCard(
              icon: Icons.fitness_center,
              title: AppStrings.exercises,
              subtitle: 'Biblioteca de exercícios',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ExerciseListScreen()),
                );
              },
            ),
            _HomeCard(
              icon: Icons.medication,
              title: AppStrings.medications,
              subtitle: 'Controle de medicações',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const SelectPetMedicationScreen(),
                  ),
                );
              },
            ),
            _HomeCard(
              icon: Icons.vaccines,
              title: AppStrings.vaccines,
              subtitle: 'Carteira de vacinação',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const SelectPetVaccineScreen(),
                  ),
                );
              },
            ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 40,
                color: AppColors.primary,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Flexible(
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
