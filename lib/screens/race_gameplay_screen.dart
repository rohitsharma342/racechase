import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../config/theme.dart';
import '../config/routes.dart';
import '../providers/app_provider.dart';
import '../widgets/control_button.dart';

class RaceGameplayScreen extends StatefulWidget {
  const RaceGameplayScreen({super.key});

  @override
  State<RaceGameplayScreen> createState() => _RaceGameplayScreenState();
}

class _RaceGameplayScreenState extends State<RaceGameplayScreen> with TickerProviderStateMixin {
  Timer? _gameTimer;
  late AnimationController _carAnimationController;
  late Animation<double> _carBounceAnimation;

  @override
  void initState() {
    super.initState();
    _carAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
    _carBounceAnimation = Tween<double>(begin: 0, end: 5).animate(
      CurvedAnimation(parent: _carAnimationController, curve: Curves.easeInOut),
    );
    _startGameLoop();
  }

  void _startGameLoop() {
    _gameTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      final provider = context.read<AppProvider>();
      if (!provider.isRacePaused) {
        provider.updateRaceProgress();
        if (provider.isRaceFinished()) {
          timer.cancel();
          _showRaceCompleteDialog();
        }
      }
    });
  }

  void _showRaceCompleteDialog() {
    final provider = context.read<AppProvider>();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, color: AppTheme.primaryColor, size: 80),
            const SizedBox(height: 16),
            Text(
              'Race Complete!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppTheme.primaryColor),
            ),
            const SizedBox(height: 8),
            Text(
              'Time: ${provider.formatRaceTime(provider.raceTime)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      provider.resetRace();
                      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppTheme.primaryColor),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Home', style: TextStyle(color: AppTheme.primaryColor)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      provider.startRace();
                      _startGameLoop();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Race Again'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showPauseMenu() {
    final provider = context.read<AppProvider>();
    provider.togglePause();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.pause_circle_filled, color: AppTheme.primaryColor, size: 60),
            const SizedBox(height: 16),
            Text(
              'Race Paused',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  provider.togglePause();
                },
                child: const Text('Resume'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                  provider.resetRace();
                  Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.errorColor),
                ),
                child: const Text('Quit Race', style: TextStyle(color: AppTheme.errorColor)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _carAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppTheme.backgroundColor,
          body: SafeArea(
            child: Stack(
              children: [
                _buildTrackView(context, provider),
                _buildHUD(context, provider),
                _buildControls(context, provider),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTrackView(BuildContext context, AppProvider provider) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1a1a2e),
            const Color(0xFF16213e),
            AppTheme.backgroundColor,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: TrackPainter(provider.raceProgress),
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _carBounceAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(provider.carPosition * 100, -_carBounceAnimation.value),
                  child: Container(
                    width: 60,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.directions_car,
                      color: AppTheme.backgroundColor,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
          ).animate().fadeIn(duration: 500.ms),
          if (provider.selectedTrack != null)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(provider.selectedTrack!.imageUrl),
                    fit: BoxFit.cover,
                    opacity: 0.3,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppTheme.backgroundColor,
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHUD(BuildContext context, AppProvider provider) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: _showPauseMenu,
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.cardColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.pause, color: AppTheme.primaryColor),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.cardColor.withOpacity(0.8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: AppTheme.primaryColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    provider.formatRaceTime(provider.raceTime),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.cardColor.withOpacity(0.8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.flag, color: AppTheme.primaryColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Lap ${provider.currentLap}/${provider.totalLaps}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.5, end: 0, duration: 400.ms),
    );
  }

  Widget _buildControls(BuildContext context, AppProvider provider) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              AppTheme.backgroundColor,
              AppTheme.backgroundColor.withOpacity(0.8),
              Colors.transparent,
            ],
          ),
        ),
        child: Column(
          children: [
            CircularPercentIndicator(
              radius: 50,
              lineWidth: 8,
              percent: provider.currentSpeed / 300,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${provider.currentSpeed}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'km/h',
                    style: TextStyle(fontSize: 10, color: AppTheme.textSecondary),
                  ),
                ],
              ),
              backgroundColor: AppTheme.surfaceColor,
              progressColor: AppTheme.primaryColor,
              circularStrokeCap: CircularStrokeCap.round,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ControlButton(
                  icon: Icons.arrow_back,
                  onPressed: provider.isRacePaused ? null : provider.steerLeft,
                  label: 'Left',
                ),
                Column(
                  children: [
                    ControlButton(
                      icon: Icons.arrow_upward,
                      onPressed: provider.isRacePaused ? null : provider.accelerate,
                      label: 'Gas',
                      isPrimary: true,
                      size: 70,
                    ),
                    const SizedBox(height: 12),
                    ControlButton(
                      icon: Icons.arrow_downward,
                      onPressed: provider.isRacePaused ? null : provider.brake,
                      label: 'Brake',
                      isDestructive: true,
                    ),
                  ],
                ),
                ControlButton(
                  icon: Icons.arrow_forward,
                  onPressed: provider.isRacePaused ? null : provider.steerRight,
                  label: 'Right',
                ),
              ],
            ),
          ],
        ),
      ).animate().fadeIn(delay: 300.ms, duration: 400.ms).slideY(begin: 0.5, end: 0, delay: 300.ms, duration: 400.ms),
    );
  }
}

class TrackPainter extends CustomPainter {
  final double progress;

  TrackPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.surfaceColor
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final centerX = size.width / 2;
    final startY = size.height;
    final endY = size.height * 0.3;

    for (int i = 0; i < 5; i++) {
      final offset = (progress * 100 + i * 50) % 250;
      final y = startY - offset;
      if (y > endY) {
        canvas.drawLine(
          Offset(centerX - 80, y),
          Offset(centerX - 80, y - 30),
          paint,
        );
        canvas.drawLine(
          Offset(centerX + 80, y),
          Offset(centerX + 80, y - 30),
          paint,
        );
      }
    }

    final dashPaint = Paint()
      ..color = AppTheme.primaryColor.withOpacity(0.5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 10; i++) {
      final offset = (progress * 200 + i * 40) % 400;
      final y = startY - offset;
      if (y > endY && y < startY - 100) {
        canvas.drawLine(
          Offset(centerX, y),
          Offset(centerX, y - 20),
          dashPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant TrackPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}