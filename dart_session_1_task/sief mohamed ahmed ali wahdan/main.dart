import 'dart:io';
 enum SessionLevel {
  beginner,
  intermediate,
  advanced,
 }
  abstract class StudyItem {
   final String title;
   final SessionLevel level;

   StudyItem(this.title, this.level);

   int estimatedMinutes();
  }
mixin descriable{
  String summaryLine();
 }
class ConceptTopic extends StudyItem with descriable {
 final int exercisesCount;
 int _completedExercises = 0;

 int get completedExercises =>_completedExercises;
 set completedExercises (int value){
  if ( value<0){
   stdout.write('u cant enter a negative exercise number');
   return;
  }
  if(value>exercisesCount){
   stdout.write('u cant exceed exercise count ');
   return;
  }
  _completedExercises = value ;
 }
 ConceptTopic copyWith({
  String? title,
  SessionLevel? level,
  int? exercisesCount,
  int? completedExercises,
 }) {
  return ConceptTopic(
   title ?? this.title,
   level ?? this.level,
   exercisesCount ?? this.exercisesCount,
   completedExercises ?? _completedExercises,
  );
 }

 ConceptTopic(super.title,
     super.level,
     this.exercisesCount,
 [int completedExercises = 0,
 ]) {
 this.completedExercises = completedExercises;
 }


 @override
 int estimatedMinutes() => exercisesCount * 10;

 @override
 String summaryLine() =>
     '[ConceptTopic] (${level
         .name}) $title | $_completedExercises/$exercisesCount exercises | ${estimatedMinutes()} min';
}
class Minilab extends StudyItem with descriable{
  final int stepsCount ;
  Minilab(super.title, super.level, this.stepsCount);

  @override
  int estimatedMinutes() => (stepsCount * 5) + 10;

  @override
  String summaryLine() =>
      '[MiniLab] (${level.name}) $title | $stepsCount steps | ${estimatedMinutes()} min';
}
int totalTimeBy(List<StudyItem> items, bool Function(StudyItem) predicate) {
 return items
     .where(predicate)
     .fold(0, (sum, item) => sum + item.estimatedMinutes());
}

void main() {
 var topic1 = ConceptTopic('Variables, Null Safety & Loops', SessionLevel.beginner, 3, 2);
 var topic2 = ConceptTopic('Functions, OOP & Mixins', SessionLevel.intermediate, 4, 1);
 var lab1 = Minilab('Collections & Polymorphism Practice', SessionLevel.advanced, 4);

 var updatedTopic1 = topic1.copyWith(level: SessionLevel.intermediate);

 List<StudyItem> studyItems = [updatedTopic1, topic2, lab1];

 stdout.write('Enter a new beginner topic title (or press Enter to skip): ');
 String? input = stdin.readLineSync();
 if (input != null && input.trim().isNotEmpty) {
  studyItems.add(ConceptTopic(input.trim(), SessionLevel.beginner, 2));
 }

 stdout.write('Filter items with estimated minutes >= ');
 int minMinutes = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

 print('\n--- All Study Items ---');
 for (var item in studyItems) {
  print((item as descriable).summaryLine());
 }

 int totalMinutes = totalTimeBy(studyItems, (item) => item.estimatedMinutes() >= minMinutes);

 Set<SessionLevel> uniqueLevels = {};
 Map<SessionLevel, int> levelCounts = {};

 for (var item in studyItems) {
  uniqueLevels.add(item.level);
  levelCounts[item.level] = (levelCounts[item.level] ?? 0) + 1;
 }

 print('\n--- Study Statistics ---');
 print('Total minutes for items >= $minMinutes min: $totalMinutes');
 print('Unique levels: ${uniqueLevels.map((l) => l.name).toList()}');
 print('Counts by level:');
 print(levelCounts);
}
