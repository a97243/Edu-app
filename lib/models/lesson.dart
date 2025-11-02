import 'language.dart';

class LessonItem {
  final String id;
  final String englishWord;
  final String swahiliWord;
  final String imageAsset;
  final String englishAudioAsset;
  final String swahiliAudioAsset;
  final String? pronunciation;

  LessonItem({
    required this.id,
    required this.englishWord,
    required this.swahiliWord,
    required this.imageAsset,
    required this.englishAudioAsset,
    required this.swahiliAudioAsset,
    this.pronunciation,
  });

  String getWord(Language language) {
    return language == Language.english ? englishWord : swahiliWord;
  }

  String getAudioAsset(Language language) {
    return language == Language.english ? englishAudioAsset : swahiliAudioAsset;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'englishWord': englishWord,
      'swahiliWord': swahiliWord,
      'imageAsset': imageAsset,
      'englishAudioAsset': englishAudioAsset,
      'swahiliAudioAsset': swahiliAudioAsset,
      'pronunciation': pronunciation,
    };
  }

  factory LessonItem.fromJson(Map<String, dynamic> json) {
    return LessonItem(
      id: json['id'],
      englishWord: json['englishWord'],
      swahiliWord: json['swahiliWord'],
      imageAsset: json['imageAsset'],
      englishAudioAsset: json['englishAudioAsset'],
      swahiliAudioAsset: json['swahiliAudioAsset'],
      pronunciation: json['pronunciation'],
    );
  }
}

class LessonPack {
  final String id;
  final String name;
  final String description;
  final String iconAsset;
  final List<LessonItem> items;
  final bool isFree;
  final int starsToUnlock;
  final String category;

  LessonPack({
    required this.id,
    required this.name,
    required this.description,
    required this.iconAsset,
    required this.items,
    this.isFree = true,
    this.starsToUnlock = 0,
    required this.category,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconAsset': iconAsset,
      'items': items.map((item) => item.toJson()).toList(),
      'isFree': isFree,
      'starsToUnlock': starsToUnlock,
      'category': category,
    };
  }

  factory LessonPack.fromJson(Map<String, dynamic> json) {
    return LessonPack(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      iconAsset: json['iconAsset'],
      items: (json['items'] as List)
          .map((item) => LessonItem.fromJson(item))
          .toList(),
      isFree: json['isFree'] ?? true,
      starsToUnlock: json['starsToUnlock'] ?? 0,
      category: json['category'],
    );
  }
}
