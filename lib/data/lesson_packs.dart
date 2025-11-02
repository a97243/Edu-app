import '../models/lesson.dart';

class LessonPackData {
  static List<LessonPack> getAllPacks() {
    return [
      getColorsPack(),
      getAnimalsPack(),
      getEmotionsPack(),
    ];
  }

  static LessonPack getColorsPack() {
    return LessonPack(
      id: 'colors',
      name: 'Colors',
      description: 'Learn colors in English and Swahili',
      iconAsset: '🎨',
      category: 'basics',
      isFree: true,
      items: [
        LessonItem(
          id: 'color_red',
          englishWord: 'Red',
          swahiliWord: 'Nyekundu',
          imageAsset: 'assets/images/colors/red.png',
          englishAudioAsset: 'assets/audio/colors/red_en.mp3',
          swahiliAudioAsset: 'assets/audio/colors/red_sw.mp3',
          pronunciation: 'nyeh-KOON-doo',
        ),
        LessonItem(
          id: 'color_blue',
          englishWord: 'Blue',
          swahiliWord: 'Bluu',
          imageAsset: 'assets/images/colors/blue.png',
          englishAudioAsset: 'assets/audio/colors/blue_en.mp3',
          swahiliAudioAsset: 'assets/audio/colors/blue_sw.mp3',
          pronunciation: 'bloo',
        ),
        LessonItem(
          id: 'color_yellow',
          englishWord: 'Yellow',
          swahiliWord: 'Manjano',
          imageAsset: 'assets/images/colors/yellow.png',
          englishAudioAsset: 'assets/audio/colors/yellow_en.mp3',
          swahiliAudioAsset: 'assets/audio/colors/yellow_sw.mp3',
          pronunciation: 'man-JAH-no',
        ),
        LessonItem(
          id: 'color_green',
          englishWord: 'Green',
          swahiliWord: 'Kijani',
          imageAsset: 'assets/images/colors/green.png',
          englishAudioAsset: 'assets/audio/colors/green_en.mp3',
          swahiliAudioAsset: 'assets/audio/colors/green_sw.mp3',
          pronunciation: 'kee-JAH-nee',
        ),
        LessonItem(
          id: 'color_orange',
          englishWord: 'Orange',
          swahiliWord: 'Machungwa',
          imageAsset: 'assets/images/colors/orange.png',
          englishAudioAsset: 'assets/audio/colors/orange_en.mp3',
          swahiliAudioAsset: 'assets/audio/colors/orange_sw.mp3',
          pronunciation: 'mah-CHOON-gwah',
        ),
        LessonItem(
          id: 'color_purple',
          englishWord: 'Purple',
          swahiliWord: 'Zambarau',
          imageAsset: 'assets/images/colors/purple.png',
          englishAudioAsset: 'assets/audio/colors/purple_en.mp3',
          swahiliAudioAsset: 'assets/audio/colors/purple_sw.mp3',
          pronunciation: 'zam-bah-RAH-oo',
        ),
      ],
    );
  }

  static LessonPack getAnimalsPack() {
    return LessonPack(
      id: 'animals',
      name: 'Animals',
      description: 'Learn animal names in English and Swahili',
      iconAsset: '🦁',
      category: 'basics',
      isFree: true,
      items: [
        LessonItem(
          id: 'animal_lion',
          englishWord: 'Lion',
          swahiliWord: 'Simba',
          imageAsset: 'assets/images/animals/lion.png',
          englishAudioAsset: 'assets/audio/animals/lion_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/lion_sw.mp3',
          pronunciation: 'SEEM-bah',
        ),
        LessonItem(
          id: 'animal_elephant',
          englishWord: 'Elephant',
          swahiliWord: 'Tembo',
          imageAsset: 'assets/images/animals/elephant.png',
          englishAudioAsset: 'assets/audio/animals/elephant_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/elephant_sw.mp3',
          pronunciation: 'TEM-boh',
        ),
        LessonItem(
          id: 'animal_giraffe',
          englishWord: 'Giraffe',
          swahiliWord: 'Twiga',
          imageAsset: 'assets/images/animals/giraffe.png',
          englishAudioAsset: 'assets/audio/animals/giraffe_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/giraffe_sw.mp3',
          pronunciation: 'TWEE-gah',
        ),
        LessonItem(
          id: 'animal_zebra',
          englishWord: 'Zebra',
          swahiliWord: 'Punda Milia',
          imageAsset: 'assets/images/animals/zebra.png',
          englishAudioAsset: 'assets/audio/animals/zebra_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/zebra_sw.mp3',
          pronunciation: 'POON-dah mee-LEE-ah',
        ),
        LessonItem(
          id: 'animal_monkey',
          englishWord: 'Monkey',
          swahiliWord: 'Tumbili',
          imageAsset: 'assets/images/animals/monkey.png',
          englishAudioAsset: 'assets/audio/animals/monkey_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/monkey_sw.mp3',
          pronunciation: 'toom-BEE-lee',
        ),
        LessonItem(
          id: 'animal_bird',
          englishWord: 'Bird',
          swahiliWord: 'Ndege',
          imageAsset: 'assets/images/animals/bird.png',
          englishAudioAsset: 'assets/audio/animals/bird_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/bird_sw.mp3',
          pronunciation: 'n-DEH-geh',
        ),
        LessonItem(
          id: 'animal_dog',
          englishWord: 'Dog',
          swahiliWord: 'Mbwa',
          imageAsset: 'assets/images/animals/dog.png',
          englishAudioAsset: 'assets/audio/animals/dog_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/dog_sw.mp3',
          pronunciation: 'mm-BWAH',
        ),
        LessonItem(
          id: 'animal_cat',
          englishWord: 'Cat',
          swahiliWord: 'Paka',
          imageAsset: 'assets/images/animals/cat.png',
          englishAudioAsset: 'assets/audio/animals/cat_en.mp3',
          swahiliAudioAsset: 'assets/audio/animals/cat_sw.mp3',
          pronunciation: 'PAH-kah',
        ),
      ],
    );
  }

  static LessonPack getEmotionsPack() {
    return LessonPack(
      id: 'emotions',
      name: 'Emotions',
      description: 'Learn to express feelings in English and Swahili',
      iconAsset: '😊',
      category: 'advanced',
      isFree: false,
      starsToUnlock: 20,
      items: [
        LessonItem(
          id: 'emotion_happy',
          englishWord: 'Happy',
          swahiliWord: 'Furaha',
          imageAsset: 'assets/images/emotions/happy.png',
          englishAudioAsset: 'assets/audio/emotions/happy_en.mp3',
          swahiliAudioAsset: 'assets/audio/emotions/happy_sw.mp3',
          pronunciation: 'foo-RAH-hah',
        ),
        LessonItem(
          id: 'emotion_sad',
          englishWord: 'Sad',
          swahiliWord: 'Huzuni',
          imageAsset: 'assets/images/emotions/sad.png',
          englishAudioAsset: 'assets/audio/emotions/sad_en.mp3',
          swahiliAudioAsset: 'assets/audio/emotions/sad_sw.mp3',
          pronunciation: 'hoo-ZOO-nee',
        ),
        LessonItem(
          id: 'emotion_excited',
          englishWord: 'Excited',
          swahiliWord: 'Msisimko',
          imageAsset: 'assets/images/emotions/excited.png',
          englishAudioAsset: 'assets/audio/emotions/excited_en.mp3',
          swahiliAudioAsset: 'assets/audio/emotions/excited_sw.mp3',
          pronunciation: 'mm-see-SEEM-koh',
        ),
        LessonItem(
          id: 'emotion_angry',
          englishWord: 'Angry',
          swahiliWord: 'Hasira',
          imageAsset: 'assets/images/emotions/angry.png',
          englishAudioAsset: 'assets/audio/emotions/angry_en.mp3',
          swahiliAudioAsset: 'assets/audio/emotions/angry_sw.mp3',
          pronunciation: 'hah-SEE-rah',
        ),
        LessonItem(
          id: 'emotion_scared',
          englishWord: 'Scared',
          swahiliWord: 'Hofu',
          imageAsset: 'assets/images/emotions/scared.png',
          englishAudioAsset: 'assets/audio/emotions/scared_en.mp3',
          swahiliAudioAsset: 'assets/audio/emotions/scared_sw.mp3',
          pronunciation: 'HOH-foo',
        ),
        LessonItem(
          id: 'emotion_surprised',
          englishWord: 'Surprised',
          swahiliWord: 'Mshtuko',
          imageAsset: 'assets/images/emotions/surprised.png',
          englishAudioAsset: 'assets/audio/emotions/surprised_en.mp3',
          swahiliAudioAsset: 'assets/audio/emotions/surprised_sw.mp3',
          pronunciation: 'mm-sh-TOO-koh',
        ),
      ],
    );
  }
}
