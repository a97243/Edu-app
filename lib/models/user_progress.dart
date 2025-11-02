class UserProgress {
  final int totalStars;
  final Set<String> completedLessons;
  final Set<String> unlockedPacks;
  final Map<String, int> packProgress; // packId -> number of completed items
  final List<Achievement> achievements;

  UserProgress({
    this.totalStars = 0,
    Set<String>? completedLessons,
    Set<String>? unlockedPacks,
    Map<String, int>? packProgress,
    List<Achievement>? achievements,
  })  : completedLessons = completedLessons ?? {},
        unlockedPacks = unlockedPacks ?? {},
        packProgress = packProgress ?? {},
        achievements = achievements ?? [];

  UserProgress copyWith({
    int? totalStars,
    Set<String>? completedLessons,
    Set<String>? unlockedPacks,
    Map<String, int>? packProgress,
    List<Achievement>? achievements,
  }) {
    return UserProgress(
      totalStars: totalStars ?? this.totalStars,
      completedLessons: completedLessons ?? this.completedLessons,
      unlockedPacks: unlockedPacks ?? this.unlockedPacks,
      packProgress: packProgress ?? this.packProgress,
      achievements: achievements ?? this.achievements,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalStars': totalStars,
      'completedLessons': completedLessons.toList(),
      'unlockedPacks': unlockedPacks.toList(),
      'packProgress': packProgress,
      'achievements': achievements.map((a) => a.toJson()).toList(),
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      totalStars: json['totalStars'] ?? 0,
      completedLessons: Set<String>.from(json['completedLessons'] ?? []),
      unlockedPacks: Set<String>.from(json['unlockedPacks'] ?? []),
      packProgress: Map<String, int>.from(json['packProgress'] ?? {}),
      achievements: (json['achievements'] as List?)
              ?.map((a) => Achievement.fromJson(a))
              .toList() ??
          [],
    );
  }
}

class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconAsset;
  final DateTime unlockedAt;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconAsset,
    required this.unlockedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconAsset': iconAsset,
      'unlockedAt': unlockedAt.toIso8601String(),
    };
  }

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      iconAsset: json['iconAsset'],
      unlockedAt: DateTime.parse(json['unlockedAt']),
    );
  }
}
