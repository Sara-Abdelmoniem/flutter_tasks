import 'dart:io';

enum SessionLevel { beginner, intermediate, advanced }

abstract class StudyItem with Describable {
  final String title;
  final SessionLevel level;
  StudyItem(this.title, this.level);
  int estimatedMinutes();
}

mixin Describable {
  String summaryLine();
}

class ConceptTopic extends StudyItem {
  final int exercisesCount;
  int _completedExercises = 0;

  ConceptTopic(String title, SessionLevel level, this.exercisesCount) : super(title, level);

  int estimatedMinutes() {
    return exercisesCount * 10;
  }

  @override
  String summaryLine() {
    return "[Topic | ${this.level.name}] ${this.title} - ${this._completedExercises}/${this.exercisesCount} done (${this.estimatedMinutes()} min)";
  }

  int get completedExercises => this._completedExercises;
  set completedExercises(int count) {
    if (count.isNegative) {
      print("completed exercises can not be negative value!");
      return;
    }

    else if (count > this.exercisesCount){
      print("completed exercises can not exceed the number of total exercises!");
      return;
    }

    else {
      this._completedExercises = count;
    }
  }

  ConceptTopic copyWith({String? title, SessionLevel? level, int? exercisesCount, int? completedExercises}) {
    ConceptTopic obj = ConceptTopic(
      title ?? this.title,
      level ?? this.level,
      exercisesCount ?? this.exercisesCount,
    );
    
    obj.completedExercises = completedExercises ?? this.completedExercises;

    return obj;
  }
}

class MiniLab extends StudyItem {
  final int stepsCount;

  MiniLab(String title, SessionLevel level, this.stepsCount) : super(title, level);

  int estimatedMinutes() {
    return stepsCount * 5 + 10;
  }

  @override
  String summaryLine() {
    return "[Lab | ${this.level.name}] ${this.title} - ${this.stepsCount} steps (${this.estimatedMinutes()} min)";
  }
}

int totalTimeBy(List<StudyItem> items, bool Function(StudyItem) predicate) {
  return items.where(predicate).fold(0, (total, item) => total + item.estimatedMinutes());
}

void main() {
  ConceptTopic ct1 = ConceptTopic("Variables, Null Safety & Loops", SessionLevel.beginner, 3);
  ct1.completedExercises = 2;

  ConceptTopic ct2 = ConceptTopic("Functions, OOP & Mixins", SessionLevel.intermediate, 4);
  ct2.completedExercises = 1;

  MiniLab ml1 = MiniLab("Collections & Polymorphism Practice", SessionLevel.advanced, 4);

  ConceptTopic ct3 = ct1.copyWith(level: SessionLevel.intermediate);

  final items = <StudyItem>[ct3, ct2, ml1];

  print("Enter a new beginner topic title (or press Enter to skip): ");
  String inTitle = (stdin.readLineSync() ?? "").trim();

  if (inTitle.isNotEmpty) {
    items.add(ConceptTopic(inTitle, SessionLevel.beginner, 2));
  }

  final levels = items.map((item) => item.level).toSet();

  final levelCounts = Map<SessionLevel, int>.fromIterables(
    levels,
    levels.map((level) {
      return items.where((item) => item.level == level).length;
    })
  );

  print("Filter items with estimated minutes >= ");
  int estimatedMinutes = (int.tryParse(stdin.readLineSync() ?? "0") ?? 0);
  estimatedMinutes = estimatedMinutes.isNegative ? 0 : estimatedMinutes;
  int totalTime = totalTimeBy(items, (item) => item.estimatedMinutes() >= estimatedMinutes);

  print("\n--- All Study Items ---\n");

  for(var item in items) {
    print("${item.summaryLine()}\n");
  }

  print("--- Study Statistics ---\n");
  print("Total minutes for items >= $estimatedMinutes min: $totalTime\n");
  // print("Unique levels: $levels\n");
  print("Unique levels: ${levels.map((level) => level.name).toList()}\n");
  // print("Counts by level: $levelCounts");
  print("Counts by level:\n{");

  for(var entry in levelCounts.entries) {
    print("${entry.key}: ${entry.value},");
  }
  print("}\n");

  // Bonus
  print("Average estimated study time: ${totalTimeBy(items, (item) => true) / items.length} min");
}