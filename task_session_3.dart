import 'dart:io' ;
enum SessionLevel{
  beginner ,
  intermediate,
  advanced ,
}
mixin Describable {
  String summaryLine();
}
abstract class StudyItem{
  final String  title ;
  final SessionLevel  level ;
  StudyItem(this.title,this.level) ;
  int estimatedMinutes() ;
}

class ConceptTopic extends StudyItem with Describable {
  final int exercisesCount;

  int _completedExercises = 0;

  ConceptTopic(String title, SessionLevel  level, this.exercisesCount)
      :super(title, level);

  int get completedExercises {
    return _completedExercises;
  }

  void set completedExercises(int x) {
    if (x < 0 || x > exercisesCount) {
      print("invaild");
    } else {
      _completedExercises = x;
    }

  }
  @override
  int estimatedMinutes() {
    return exercisesCount * 10;
  }
    @override
    String summaryLine() {
      return "ConceptTopic: $title , SessionLevel:$level,exercisesCount:$exercisesCount,completedExercises:$completedExercises,estimatedMinutes:${estimatedMinutes()}";
    }
    ConceptTopic copyWith({ String? title,  SessionLevel? level,  int? exercisesCount, int? completedExercises,}) {
      return ConceptTopic(title ?? this.title,
        level ?? this.level,
        exercisesCount ?? this.exercisesCount,

      )
        ..completedExercises =
               completedExercises ?? this.completedExercises;
    }






}
  class MiniLab extends StudyItem with Describable{
   final int stepsCount ;
   MiniLab(String  title ,SessionLevel level,this.stepsCount):super(title, level);
  @override
  int estimatedMinutes(){
  return( stepsCount*5)+10 ;
  }
   @override
   String summaryLine() {
     return " MiniLab: $title , SessionLevel:$level,stepsCount:$stepsCount,estimatedMinutes:${estimatedMinutes()}";
   }
  }
int totalTimeBy(List<StudyItem> items,bool Function(StudyItem)predicate){
  return items.where(predicate).fold(0,(sum,item)=>sum+item.estimatedMinutes()
  );
}


void main() {
  ConceptTopic  c1=ConceptTopic("Variables, Null Safety & Loops",SessionLevel.beginner,3) ;
  c1.completedExercises = 2;
  ConceptTopic c3 = c1.copyWith(
    level: SessionLevel.intermediate,
  );
  ConceptTopic  c2=ConceptTopic("Functions, OOP & Mixins",SessionLevel.intermediate,4) ;
  c2.completedExercises = 1;
  MiniLab lab=MiniLab("Collections & Polymorphism Practice",SessionLevel.advanced,4) ;
  List<StudyItem> studyItems = [];
  studyItems.add( c3 );
  studyItems.add( c2 );
  studyItems.add( lab );
  print("Enter a new beginner topic title (or press Enter to skip):");
   String? topic=stdin.readLineSync() ;
  if (topic != null && topic.isNotEmpty) {
    ConceptTopic newTopic = ConceptTopic(topic, SessionLevel.beginner, 2);
    studyItems.add(newTopic);
  }
    else{
    print("No topic was added.");

  }
  print("Filter items with estimated minutes >=");
  String? input = stdin.readLineSync();
  int threshold = int.tryParse(input ?? "") ?? 0;
  print("--- All Study Items ---");
  for (StudyItem item in studyItems) {
    if (item is ConceptTopic) {
      print(item.summaryLine());
    } else if (item is MiniLab) {
      print(item.summaryLine());
    }
  }
  print("--- Study Statistics ---");
  int result = totalTimeBy( studyItems,(item) =>item.estimatedMinutes() >=threshold) ;
  print("Total minutes for items >= $threshold min: $result");
  Set<SessionLevel> levels = {};
  for (StudyItem item in studyItems) {
    levels.add(item.level);
  }
  print("Unique levels:");
  print(levels);
  Map<SessionLevel, int> levelCounts = {};
  for (StudyItem item in studyItems){
    levelCounts[item.level] =
        (levelCounts[item.level] ?? 0) + 1;
  }
  print("Counts by level:");
  print(levelCounts);



}