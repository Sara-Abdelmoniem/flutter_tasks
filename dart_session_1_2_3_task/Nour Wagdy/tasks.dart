/*import 'dart:io';
/////////////////////////enum////////////////////////////////
enum sessionLevel1
    {
  beginner,intermediate,advanced
}
//////////////////////////mixin////////////////////////////////
mixin Describable
{
  String summaryLine();
}
/////////////////////////ConceptTopic///////////////////////////
class ConceptTopic extends StudyItem with Describable
{
  final int exercisesCount;
  int _completedExercises ;
  ConceptTopic({
    required String title,
    required sessionLevel1 level,
    required this.exercisesCount,
    this._completedExercises=0,
  }):super(title,level);


  int get completedExercises=> _completedExercises;

  void set completedExercises(int value)
  {
    if (value<0)
      print("the value cannot be negative");
    else if (value>exercisesCount)
      print("the value cannot be exceed te total exercisesCount");
    else
      _completedExercises=value;
  }

  @override
  int estimatedMinutes()
  {
    return exercisesCount*10 ;
  }
  @override
  String summaryLine()
  {
    return('Topic | ${level.name} '
        'Title | $title'
        '$completedExercises / $exercisesCount '
        '${estimatedMinutes()} min ');
  }

  ConceptTopic copyWith
      ({
    String?title,
    sessionLevel1?level,
    int?exercisesCount,
    int?completedExercises
  })
  {
    return ConceptTopic(
        title: title ??this.title,
        level: level??this.level,
        exercisesCount: exercisesCount ?? this.exercisesCount,
        completedExercises:completedExercises ?? this.completedExercises);
  }
}
/////////////////////////////MiniLab///////////////////////////
class MiniLab extends StudyItem with Describable
{
  final int stepsCount;
  MiniLab
      ({
    required String title,
    required sessionLevel1 level,
    required this.stepsCount
  }):super(title,level);

  @override
  int estimatedMinutes()
  {
    return (stepsCount * 5) + 10 ;
  }
  @override
  String summaryLine()
  {
    return('Topic | ${level.name} '
        'Title | $title'
        '$stepsCount step'
        '${estimatedMinutes()} min');
  }
}
///////////////////////////StudyItem//////////////////////////////
abstract class StudyItem
{
  final String title ;
  final sessionLevel1 level;

  StudyItem(this.title ,this.level);

  int estimatedMinutes();
}
///////////////////////////////////////////////////////////////
int totalTimeBy(List<StudyItem> items, bool Function(StudyItem) predicate)
{
  return items
      .where(predicate)
      .fold(0,(total, items)=> total + items.estimatedMinutes());
}


void main()
{
  ConceptTopic topic1=ConceptTopic(
      title: 'Variables, Null Safety & Loops',
      level: sessionLevel1.beginner,
      exercisesCount:3,
      completedExercises: 2);

  ConceptTopic topic2=ConceptTopic(
      title: 'Functions, OOP & Mixins',
      level: sessionLevel1.intermediate,
      exercisesCount:4,
      completedExercises: 1);
  MiniLab topic3=MiniLab(
      title:'Collections & Polymorphism Practice' ,
      level: sessionLevel1.advanced,
      stepsCount: 4);

  ConceptTopic update1 =topic1.copyWith(level: sessionLevel1.intermediate);

  List<StudyItem> studyItems= [update1,topic2,topic3];



  print('Enter a new beginner topic title (or press Enter to skip):');
  String? newtitle =stdin.readLineSync();

  if(newtitle!=null&&newtitle.trim().isNotEmpty)
  {
    studyItems.add(
      ConceptTopic(
          title: newtitle.trim(),
          level: sessionLevel1.beginner,
          exercisesCount: 2),
    );
  }
  print('\nFilter items with estimated minutes >=');

  String? input = stdin.readLineSync();
  int minMinutes = int.tryParse(input ?? '') ?? 0;


  print('\n--- All Study Items ---\n');

  for (StudyItem item in studyItems) {
    if (item is Describable)
    {
      print((item as Describable).summaryLine());
    }
  }

  int totalestimated =totalTimeBy(studyItems, (item)=>item.estimatedMinutes()>=minMinutes);

  Set<sessionLevel1> UniqueDifLevel={};
  for(StudyItem x in studyItems)
  {UniqueDifLevel.add(x.level);}

  Map<sessionLevel1,int> count={};
  for(StudyItem x in studyItems)
  {count[x.level]=(count[x.level]??0)+1;}

  print('--- Study Statistics ---\n');

  print('Total minutes for items >= $minMinutes min: $totalestimated');

  print('\nUnique levels: ${UniqueDifLevel.map((e) => e.name).toList()}');

  print('\nCounts by level:');
  print(count);


}*/


