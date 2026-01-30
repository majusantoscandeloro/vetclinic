import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/medication.dart';
import '../../../data/models/pet.dart';
import '../../../data/models/vaccine.dart';
import '../../providers/medication_provider.dart';
import '../../providers/session_provider.dart';
import '../../providers/vaccine_provider.dart';
import 'tutor_home_screen.dart';
import 'tutor_medications_screen.dart';
import 'tutor_vaccines_screen.dart';
import 'tutor_visits_screen.dart';

class TutorDashboardScreen extends StatefulWidget {
  final Pet pet;

  const TutorDashboardScreen({super.key, required this.pet});

  @override
  State<TutorDashboardScreen> createState() => _TutorDashboardScreenState();
}

class _TutorDashboardScreenState extends State<TutorDashboardScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MedicationProvider>().loadMedicationsByPetId(widget.pet.id!);
      context.read<VaccineProvider>().loadVaccinesByPetId(widget.pet.id!);
      context.read<SessionProvider>().loadSessionsByPetId(widget.pet.id!);
    });
  }

  List<Widget> get _screens => [
    _DashboardContent(
      pet: widget.pet,
      onNavigateToIndex: (i) => setState(() => _selectedIndex = i),
    ),
    TutorMedicationsScreen(pet: widget.pet),
    TutorVaccinesScreen(pet: widget.pet),
    TutorVisitsScreen(pet: widget.pet),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pet.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_horiz),
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const TutorHomeScreen()),
                (route) => false,
              );
            },
            tooltip: 'Trocar pet',
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: AppStrings.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication_outlined),
            activeIcon: Icon(Icons.medication),
            label: AppStrings.medications,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.vaccines_outlined),
            activeIcon: Icon(Icons.vaccines),
            label: AppStrings.vaccines,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services_outlined),
            activeIcon: Icon(Icons.medical_services),
            label: AppStrings.lastVisits,
          ),
        ],
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  final Pet pet;
  final ValueChanged<int>? onNavigateToIndex;

  const _DashboardContent({required this.pet, this.onNavigateToIndex});

  static bool _isMedicationActiveToday(DateTime now, Medication m) {
    final today = DateTime(now.year, now.month, now.day);
    final startDateOnly = DateTime(m.startDate.year, m.startDate.month, m.startDate.day);
    final endDateOnly = DateTime(m.endDate.year, m.endDate.month, m.endDate.day);
    return m.isActive &&
        !startDateOnly.isAfter(today) &&
        !endDateOnly.isBefore(today);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return Consumer3<MedicationProvider, VaccineProvider, SessionProvider>(
      builder: (context, medProv, vacProv, sessProv, _) {
        final activeMeds = medProv.medications
            .where((m) => _isMedicationActiveToday(now, m))
            .toList();
        final upcomingVaccines = vacProv.vaccines
            .where((v) => v.nextDose != null && !v.nextDose!.isBefore(today))
            .toList()
          ..sort((a, b) => (a.nextDose!).compareTo(b.nextDose!));
        final lastVisits = sessProv.sessions.take(3).toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 8),
            _SectionCard(
              title: AppStrings.medicationsToday,
              icon: Icons.medication,
              onSeeAll: activeMeds.isEmpty ? null : () => onNavigateToIndex?.call(1),
              child: activeMeds.isEmpty
                  ? const _EmptyState(text: AppStrings.noMedications)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: activeMeds.take(5).map((m) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${m.name} • ${m.schedule.join(", ")}',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      )).toList(),
                    ),
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: AppStrings.nextVaccines,
              icon: Icons.vaccines,
              onSeeAll: upcomingVaccines.isEmpty ? null : () => onNavigateToIndex?.call(2),
              child: upcomingVaccines.isEmpty
                  ? const _EmptyState(text: AppStrings.noVaccines)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: upcomingVaccines.take(3).map((v) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          '${v.name} • ${AppStrings.nextDoseDate}: ${Formatters.formatDate(v.nextDose!)}',
                          style: const TextStyle(fontSize: 14),
                        ),
                      )).toList(),
                    ),
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: AppStrings.lastVisits,
              icon: Icons.medical_services,
              onSeeAll: lastVisits.isEmpty ? null : () => onNavigateToIndex?.call(3),
              child: lastVisits.isEmpty
                  ? const _EmptyState(text: AppStrings.noVisits)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: lastVisits.map((s) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          '${Formatters.formatDateTime(s.dateTime)} • ${s.professional}\n${s.complaint}',
                          style: const TextStyle(fontSize: 14),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )).toList(),
                    ),
            ),
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final VoidCallback? onSeeAll;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (onSeeAll != null)
                  TextButton(
                    onPressed: onSeeAll,
                    child: const Text(AppStrings.viewAll),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String text;

  const _EmptyState({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
