import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../config/routes.dart';
import '../providers/app_provider.dart';
import '../data/static_data.dart';

class RaceSetupScreen extends StatefulWidget {
  const RaceSetupScreen({super.key});

  @override
  State<RaceSetupScreen> createState() => _RaceSetupScreenState();
}

class _RaceSetupScreenState extends State<RaceSetupScreen> {
  final PageController _carController = PageController(viewportFraction: 0.75);
  final PageController _trackController = PageController(viewportFraction: 0.75);
  String? _validationError;

  @override
  void dispose() {
    _carController.dispose();
    _trackController.dispose();
    super.dispose();
  }

  void _startRace(BuildContext context, AppProvider provider) {
    if (!provider.canStartRace()) {
      setState(() {
        _validationError = 'Please select both a car and a track to start the race.';
      });
      return;
    }
    setState(() {
      _validationError = null;
    });
    provider.startRace();
    Navigator.pushNamed(context, AppRoutes.raceGameplay);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppTheme.backgroundColor,
          appBar: AppBar(
            title: const Text('Race Setup'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                provider.resetRace();
                Navigator.pop(context);
              },
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Your Car',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ).animate().fadeIn(duration: 400.ms),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 280,
                      child: PageView.builder(
                        controller: _carController,
                        itemCount: provider.unlockedCars.length,
                        onPageChanged: (index) {
                          provider.selectCar(provider.unlockedCars[index]);
                        },
                        itemBuilder: (context, index) {
                          final car = provider.unlockedCars[index];
                          final isSelected = provider.selectedCar?.id == car.id;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                            decoration: BoxDecoration(
                              color: AppTheme.cardColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                                width: 3,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: AppTheme.primaryColor.withOpacity(0.3),
                                        blurRadius: 20,
                                        spreadRadius: 2,
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(17)),
                                    child: Image.network(
                                      car.imageUrl,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      errorBuilder: (context, error, stackTrace) => Container(
                                        color: AppTheme.surfaceColor,
                                        child: const Icon(Icons.directions_car, size: 60, color: AppTheme.primaryColor),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          car.name,
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        _buildStatBar('Speed', car.speed),
                                        const SizedBox(height: 4),
                                        _buildStatBar('Acceleration', car.acceleration),
                                        const SizedBox(height: 4),
                                        _buildStatBar('Handling', car.handling),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ).animate().fadeIn(delay: 100.ms, duration: 400.ms).slideX(begin: 0.2, end: 0, delay: 100.ms, duration: 400.ms),
                    const SizedBox(height: 24),
                    Text(
                      'Select Track',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: PageView.builder(
                        controller: _trackController,
                        itemCount: StaticData.tracks.length,
                        onPageChanged: (index) {
                          provider.selectTrack(StaticData.tracks[index]);
                        },
                        itemBuilder: (context, index) {
                          final track = StaticData.tracks[index];
                          final isSelected = provider.selectedTrack?.id == track.id;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                                width: 3,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: AppTheme.primaryColor.withOpacity(0.3),
                                        blurRadius: 20,
                                        spreadRadius: 2,
                                      ),
                                    ]
                                  : [],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(17),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.network(
                                    track.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      color: AppTheme.surfaceColor,
                                      child: const Icon(Icons.terrain, size: 60, color: AppTheme.primaryColor),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.transparent,
                                          Colors.black.withOpacity(0.8),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 16,
                                    left: 16,
                                    right: 16,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          track.name,
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            _buildTrackTag(track.difficulty),
                                            const SizedBox(width: 8),
                                            _buildTrackTag('${track.laps} Laps'),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ).animate().fadeIn(delay: 300.ms, duration: 400.ms).slideX(begin: 0.2, end: 0, delay: 300.ms, duration: 400.ms),
                    const SizedBox(height: 24),
                    Text(
                      'Difficulty Level',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ).animate().fadeIn(delay: 400.ms, duration: 400.ms),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: StaticData.difficultyLevels.map((difficulty) {
                        final isSelected = provider.selectedDifficulty == difficulty;
                        return GestureDetector(
                          onTap: () => provider.setDifficulty(difficulty),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? AppTheme.primaryColor : AppTheme.cardColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? AppTheme.primaryColor : AppTheme.surfaceColor,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              difficulty,
                              style: TextStyle(
                                color: isSelected ? AppTheme.backgroundColor : AppTheme.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ).animate().fadeIn(delay: 500.ms, duration: 400.ms),
                    if (_validationError != null) ...
                      [
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.errorColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.errorColor),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.warning_amber, color: AppTheme.errorColor),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _validationError!,
                                  style: const TextStyle(color: AppTheme.errorColor),
                                ),
                              ),
                            ],
                          ),
                        ).animate().shake(duration: 400.ms),
                      ],
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => _startRace(context, provider),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.play_arrow, size: 28),
                            SizedBox(width: 8),
                            Text('START RACE', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 600.ms, duration: 400.ms).scale(
                          begin: const Offset(0.9, 0.9),
                          end: const Offset(1, 1),
                          delay: 600.ms,
                          duration: 400.ms,
                        ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatBar(String label, int value) {
    return Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / 100,
              backgroundColor: AppTheme.surfaceColor,
              valueColor: AlwaysStoppedAnimation<Color>(
                value > 90 ? AppTheme.successColor : AppTheme.primaryColor,
              ),
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$value',
          style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildTrackTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: AppTheme.primaryColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}