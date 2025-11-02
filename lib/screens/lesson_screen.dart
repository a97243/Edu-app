import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../models/lesson.dart';
import '../models/language.dart';
import '../providers/app_state.dart';
import '../services/audio_service.dart';
import '../widgets/lesson_item_card.dart';
import '../widgets/completion_dialog.dart';

class LessonScreen extends StatefulWidget {
  final LessonPack pack;

  const LessonScreen({Key? key, required this.pack}) : super(key: key);

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int _currentIndex = 0;
  final AudioService _audioService = AudioService();
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final currentItem = widget.pack.items[_currentIndex];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.orange[300]!,
              Colors.pink[300]!,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  _buildHeader(context),
                  _buildProgressIndicator(),
                  Expanded(
                    child: LessonItemCard(
                      item: currentItem,
                      language: appState.currentLanguage,
                      onPlayAudio: () => _playAudio(currentItem, appState.currentLanguage),
                    ),
                  ),
                  _buildNavigationButtons(appState),
                ],
              ),
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                  shouldLoop: false,
                  colors: const [
                    Colors.green,
                    Colors.blue,
                    Colors.pink,
                    Colors.orange,
                    Colors.purple,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 32),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Text(
            '${widget.pack.iconAsset} ${widget.pack.name}',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.pack.items.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == _currentIndex
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${_currentIndex + 1} of ${widget.pack.items.length}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(AppState appState) {
    final isLastItem = _currentIndex == widget.pack.items.length - 1;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentIndex > 0)
            ElevatedButton.icon(
              onPressed: _previousItem,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Previous'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          else
            const SizedBox(),
          ElevatedButton.icon(
            onPressed: () => isLastItem ? _completeLesson(appState) : _nextItem(appState),
            icon: Icon(isLastItem ? Icons.check : Icons.arrow_forward),
            label: Text(isLastItem ? 'Complete' : 'Next'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _previousItem() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  void _nextItem(AppState appState) {
    if (_currentIndex < widget.pack.items.length - 1) {
      // Mark current lesson as completed
      final currentItem = widget.pack.items[_currentIndex];
      appState.completeLesson(currentItem.id, widget.pack.id);

      setState(() {
        _currentIndex++;
      });

      // Show celebration
      _confettiController.play();
    }
  }

  void _completeLesson(AppState appState) {
    // Mark final lesson as completed
    final currentItem = widget.pack.items[_currentIndex];
    appState.completeLesson(currentItem.id, widget.pack.id);

    _confettiController.play();

    // Show completion dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => CompletionDialog(
        pack: widget.pack,
        onClose: () {
          Navigator.pop(context); // Close dialog
          Navigator.pop(context); // Go back to home
        },
      ),
    );
  }

  Future<void> _playAudio(LessonItem item, Language language) async {
    final audioAsset = item.getAudioAsset(language);
    await _audioService.playAudio(audioAsset);
  }
}
