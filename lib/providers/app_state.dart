import 'package:flutter/foundation.dart';
import '../models/language.dart';
import '../models/lesson.dart';
import '../models/user_progress.dart';
import '../services/storage_service.dart';
import '../data/lesson_packs.dart';

class AppState extends ChangeNotifier {
  Language _currentLanguage = Language.english;
  UserProgress _progress = UserProgress();
  List<LessonPack> _allPacks = [];
  bool _isLoading = true;

  Language get currentLanguage => _currentLanguage;
  UserProgress get progress => _progress;
  List<LessonPack> get allPacks => _allPacks;
  bool get isLoading => _isLoading;

  AppState() {
    _initialize();
  }

  Future<void> _initialize() async {
    _isLoading = true;
    notifyListeners();

    // Load all lesson packs
    _allPacks = LessonPackData.getAllPacks();

    // Load user progress
    _progress = await StorageService.loadProgress();

    // Load language preference
    final languageCode = await StorageService.loadLanguagePreference();
    if (languageCode == 'sw') {
      _currentLanguage = Language.swahili;
    }

    _isLoading = false;
    notifyListeners();
  }

  void toggleLanguage() {
    _currentLanguage = _currentLanguage == Language.english
        ? Language.swahili
        : Language.english;
    StorageService.saveLanguagePreference(_currentLanguage.code);
    notifyListeners();
  }

  void setLanguage(Language language) {
    _currentLanguage = language;
    StorageService.saveLanguagePreference(_currentLanguage.code);
    notifyListeners();
  }

  bool isPackUnlocked(LessonPack pack) {
    if (pack.isFree) return true;
    return _progress.totalStars >= pack.starsToUnlock;
  }

  int getPackProgress(String packId) {
    return _progress.packProgress[packId] ?? 0;
  }

  Future<void> completeLesson(String lessonId, String packId) async {
    if (_progress.completedLessons.contains(lessonId)) {
      return; // Already completed
    }

    final updatedCompletedLessons = Set<String>.from(_progress.completedLessons)
      ..add(lessonId);

    final updatedPackProgress = Map<String, int>.from(_progress.packProgress);
    updatedPackProgress[packId] = (updatedPackProgress[packId] ?? 0) + 1;

    // Award star for completing lesson
    final newStarCount = _progress.totalStars + 1;

    _progress = _progress.copyWith(
      completedLessons: updatedCompletedLessons,
      packProgress: updatedPackProgress,
      totalStars: newStarCount,
    );

    await StorageService.saveProgress(_progress);
    notifyListeners();
  }

  Future<void> addStars(int count) async {
    _progress = _progress.copyWith(
      totalStars: _progress.totalStars + count,
    );
    await StorageService.saveProgress(_progress);
    notifyListeners();
  }

  Future<void> resetProgress() async {
    _progress = UserProgress();
    await StorageService.saveProgress(_progress);
    notifyListeners();
  }

  List<LessonPack> getAvailablePacks() {
    return _allPacks.where((pack) => isPackUnlocked(pack)).toList();
  }

  List<LessonPack> getLockedPacks() {
    return _allPacks.where((pack) => !isPackUnlocked(pack)).toList();
  }
}
