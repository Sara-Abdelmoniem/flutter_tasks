import 'dart:io';

enum SessionLevel {
  beginner,
  intermediate,
  advanced
}

abstract class StudyItem {
  final String title;
  final SessionLevel level;

  StudyItem(
      {
    required this.title,
    required this.level,
      }
  );

  int estimatedMinutes();
}
mixin Describable {
  String summaryLine();
}

class ConceptTopic extends StudyItem with Describable {
  final int exercisesCount;
  int _completedExercises = 0;

  int get completedExercises => _completedExercises;

  set completedExercises(int value) {
    if (value < 0 || value > exercisesCount) {
      print('invalid completed exercises count');
    } else {
      _completedExercises = value;
    }
  }

  ConceptTopic copyWith({
    String? title,
    SessionLevel? level,
    int? exercisesCount,
    int? completedExercises,
  }) {
    final newTopic = ConceptTopic(
      title: title ?? this.title,
      level: level ?? this.level,
      exercisesCount: exercisesCount ?? this.exercisesCount,
    );

    newTopic.completedExercises =
        completedExercises ?? this.completedExercises;

    return newTopic;
  }

  ConceptTopic({
    required super.title,
    required super.level,
    required this.exercisesCount,
  });

  @override
  int estimatedMinutes()
  {
    return exercisesCount * 10;
  }

  @override
  String summaryLine()
  {
    return '[Topic | ${level.name}] $title — $_completedExercises/$exercisesCount done (${estimatedMinutes()} min)';
  }
}

class MiniLab extends StudyItem with Describable
{
  final int stepsCount;

  MiniLab({
    required super.title,
    required super.level,
    required this.stepsCount,
  });

  @override
  int estimatedMinutes()
  {
    return (stepsCount * 5) + 10;
  }

  @override
  String summaryLine()
  {
    return '[Lab | ${level.name}] $title — $stepsCount steps (${estimatedMinutes()} min)';  }
}

void main()
{
  ConceptTopic topic1 = ConceptTopic(
    title: 'Variables, Null Safety & Loops',
    level: SessionLevel.beginner,
    exercisesCount: 3,
  );
  topic1.completedExercises = 2;

  ConceptTopic updatedTopic1 = topic1.copyWith(
    level: SessionLevel.intermediate,
  );

  ConceptTopic topic2 = ConceptTopic(
    title: 'Functions, OOP & Mixins',
    level: SessionLevel.intermediate,
    exercisesCount: 4,
  );

  topic2.completedExercises = 1;

  MiniLab lab1 = MiniLab(
    title: 'Collections & Polymorphism Practice',
    level: SessionLevel.advanced,
    stepsCount: 4,
  );

  List<StudyItem> studyItems = [
    updatedTopic1,
    topic2,
    lab1,
  ];

  print('Enter a new beginner topic title (or press Enter to skip):');

  String? newTitle = stdin.readLineSync();

  if (newTitle != null && newTitle.isNotEmpty) {
    ConceptTopic newTopic = ConceptTopic
      (
      title: newTitle,
      level: SessionLevel.beginner,
      exercisesCount: 2,
    );

    studyItems.add(newTopic);
  }

  Set<SessionLevel> levels = studyItems
      .map((item) => item.level)
      .toSet();

  Map<SessionLevel, int> levelCounts = {};

  for (var level in levels) {
    levelCounts[level] = studyItems
        .where((item) => item.level == level)
        .length;
  }

  for (var item in studyItems) {
    print((item as Describable).summaryLine());
  }

  print('Unique levels: $levels');
  print('Level counts: $levelCounts');

  print('Filter items with estimated minutes >=');

  String? input = stdin.readLineSync();

  int minMinutes = int.tryParse(input ?? '') ?? 0;

  int totalTime = totalTimeBy
    (
    studyItems,
        (item) => item.estimatedMinutes() >= minMinutes,
  );

  print('Total estimated time: $totalTime minutes');

}

int totalTimeBy(
    List<StudyItem> items,
    bool Function(StudyItem) predicate,
    ) {
  return items
      .where(predicate)
      .fold(0, (total, item) => total + item.estimatedMinutes());
}