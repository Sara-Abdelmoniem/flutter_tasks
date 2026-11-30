import 'dart:io';
enum SessionLevel{
  beginner,
  intermediate,
  advanced;
}
abstract class StudyItem{

  final String title;
  final SessionLevel level;
  StudyItem(this.title,this.level);
  int estimatedMinutes();
}
class ConceptTopics extends StudyItem with Describable{
  final int exercisesCount;
   int _completedExercises=0;

  ConceptTopics(String title,SessionLevel level, this.exercisesCount):super(title,level);
@override
int estimatedMinutes(){
  return  exercisesCount*10;
}
  @override
  String summaryLine(){
  return '[Topic | ${level.name}] $title — '
      '$_completedExercises/$exercisesCount done (${estimatedMinutes()} min)';

  }
  int get completedExercises=>_completedExercises;
set completedExercises(int compX){
  if (compX<0||compX>exercisesCount){
    print('Invalid:Cannot be negative or exceed $exercisesCount');
    return;
  }

  _completedExercises=compX;
      }

  ConceptTopics copyWith({String ?title, SessionLevel ?level,int ?exercisesCount,int? completedExercises}){

  var copy=ConceptTopics(
  title ?? this.title,
  level ?? this.level,
  exercisesCount ?? this.exercisesCount
  );
  copy.completedExercises = completedExercises ?? _completedExercises;
  return  copy;
  }

}

class MiniLabs extends StudyItem with Describable{
  final int stepsCount;

  MiniLabs(String title,SessionLevel level,this.stepsCount ):super(title,level);

  @override
  int estimatedMinutes(){
    return (stepsCount *5)+10;
  }

  @override
  String summaryLine(){
    return '[Lab   | ${level.name}] $title — '
        '$stepsCount steps (${estimatedMinutes()} min)';
  }
}

mixin Describable{

String summaryLine();

}

int totalTimeBy(List<StudyItem> items, bool Function(StudyItem) predicate){

    return items
      .where(predicate)
      .fold(0, (sum, item) => sum + item.estimatedMinutes());

}
void levels(List<StudyItem> items) {
  Set<SessionLevel> unique = {};
  for (var i in items) {
    unique.add(i.level);
  }
  print('Unique levels: ${unique.map((l) => l.name).toList()}\n');

  Map<SessionLevel, int> count = {};
  for (var j in items) {
    count[j.level] = (count[j.level] ?? 0) + 1;
  }
  print('Items per level: $count');
}

  void main() {

  var obj1=ConceptTopics('Variables, Null Safety & Loops',SessionLevel.beginner,3,);
  obj1.completedExercises=2;
 var obj2=ConceptTopics('Functions, OOP & Mixins',SessionLevel.intermediate,4);
 obj2.completedExercises=1;
 var lab1=MiniLabs('Collections & Polymorphism Practice',SessionLevel.advanced,4);
var copy_obj1=obj1.copyWith(level:SessionLevel.intermediate);

  List<StudyItem> items=[copy_obj1,obj2,lab1];
  stdout.write('Enter a new beginner topic title (or press Enter to skip):');
  String? input1 = stdin.readLineSync();
  String title=(input1??'');
  if (title.isNotEmpty) {
    items.add(ConceptTopics(title, SessionLevel.beginner, 2));
    print('Topic added.');
  } else {
    print('Skipped.');
  }
  stdout.write('\n Filter items with estimated minutes >= ');
  String? input2 = stdin.readLineSync();

int min=int.tryParse(input2 ?? '')??0;

  int total = totalTimeBy(items, (item) => item.estimatedMinutes() >= min);
  print('Total time for items with >= $min minutes: $total');

  print('\n--- All Study Items ---\n');

  for (var item in items) {
    print((item as Describable).summaryLine());
  }
  print('--- Study Statistics ---\n');
  print('Total minutes for items >= $min min: $total\n');
  levels(items);

  }
