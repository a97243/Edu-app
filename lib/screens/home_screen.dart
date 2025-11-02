import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/lesson.dart';
import 'lesson_screen.dart';
import 'parental_controls_screen.dart';
import '../widgets/pack_card.dart';
import '../widgets/star_display.dart';
import '../widgets/language_toggle.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue[300]!,
              Colors.purple[300]!,
            ],
          ),
        ),
        child: SafeArea(
          child: Consumer<AppState>(
            builder: (context, appState, child) {
              if (appState.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              }

              return Column(
                children: [
                  _buildHeader(context, appState),
                  Expanded(
                    child: _buildPacksList(context, appState),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppState appState) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Learn & Play',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black26,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  StarDisplay(stars: appState.progress.totalStars),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white, size: 32),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ParentalControlsScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          const LanguageToggle(),
        ],
      ),
    );
  }

  Widget _buildPacksList(BuildContext context, AppState appState) {
    final availablePacks = appState.getAvailablePacks();
    final lockedPacks = appState.getLockedPacks();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (availablePacks.isNotEmpty) ...[
          _buildSectionTitle('Available Lessons'),
          const SizedBox(height: 12),
          ...availablePacks.map((pack) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PackCard(
                  pack: pack,
                  isLocked: false,
                  progress: appState.getPackProgress(pack.id),
                  totalItems: pack.items.length,
                  onTap: () => _openPack(context, pack),
                ),
              )),
        ],
        if (lockedPacks.isNotEmpty) ...[
          const SizedBox(height: 24),
          _buildSectionTitle('Locked Lessons'),
          const SizedBox(height: 12),
          ...lockedPacks.map((pack) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PackCard(
                  pack: pack,
                  isLocked: true,
                  progress: 0,
                  totalItems: pack.items.length,
                  onTap: () => _showLockedDialog(context, pack),
                ),
              )),
        ],
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  void _openPack(BuildContext context, LessonPack pack) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LessonScreen(pack: pack),
      ),
    );
  }

  void _showLockedDialog(BuildContext context, LessonPack pack) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🔒 Locked'),
        content: Text(
          'Earn ${pack.starsToUnlock} stars to unlock this pack!\n\nYou need ${pack.starsToUnlock - Provider.of<AppState>(context, listen: false).progress.totalStars} more stars.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
