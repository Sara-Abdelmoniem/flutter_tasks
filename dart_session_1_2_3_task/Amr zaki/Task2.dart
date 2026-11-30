import 'dart:io';

enum SessionLevel
{
  beginner,
  intermediate,
  advanced,
}

mixin Describable
{
  String summaryLine();
}

abstract class StudyItem
{
  final String title;
  final SessionLevel level;
  
  StudyItem(this.title,this.level);

  int estimatedMinutes();
}

class ConceptTopic extends StudyItem with Describable
{
  final int exercisesCount;
  int _completedExercises = 0;

  ConceptTopic(super.title,super.level,this.exercisesCount,this._completedExercises);

  int get completedExercises => _completedExercises;

  ConceptTopic copywith
  (
    {
      String ? title,
      SessionLevel ? level,
      int ? exerciseCount,
      int ? completedExercises,
    }
  )
  {
    return ConceptTopic(
      title ?? this.title,
      level ?? this.level,
      exerciseCount ?? this.exercisesCount,
      completedExercises ?? _completedExercises,
    );
  }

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
  
  set copletedExercises(int value)
  {
    if (value < 0)
    {
      print('Invalid Input (Can not enter neagtive number)');
      return;
    }
    if(value > exercisesCount)
    {
      print('Your total exercises are $exercisesCount (Can not enter more as (completed))');
      return;
    }
    _completedExercises = value;
  }
}

class MiniLab extends StudyItem with Describable
{
  final int stepsCount;

  MiniLab(super.title,super.level,this.stepsCount);

  @override
  int estimatedMinutes()
  {
    return (stepsCount * 5) + 10;
  }

  @override
  String summaryLine()
  {
    return '[Lab   | ${level.name}] $title — $stepsCount steps (${estimatedMinutes()} min)';
  }

}

int totalTimeBy(List<StudyItem> items,bool Function(StudyItem) predicate)
{
  return items
      .where(predicate)
      .fold(0, (total,item) => total + item.estimatedMinutes());
}

void main()
{
  final predefinedData1 = ConceptTopic
  (
    'Variables, Null Safety & Loops',
    SessionLevel.beginner,
    3,
    2,
  );

  final predefinedData2 = ConceptTopic
  (
    'Functions, OOP & Mixins',
    SessionLevel.intermediate,
    4,
    1,
  );

  final minilab = MiniLab
  (
    'Collections & Polymorphism Practice',
    SessionLevel.advanced,
    4,
  );

  final updateData1 = predefinedData1.copywith
  (
    level: SessionLevel.intermediate,
  );

  final List<StudyItem> studyItems =
  [
    updateData1,
    predefinedData2,
    minilab,
  ];

  stdout.writeln('Enter a new beginner topic title (or press Enter to skip):');
  final trimmedTitle = (stdin.readLineSync() ?? '').trim();

  if (trimmedTitle.isNotEmpty) {
    print('Choose difficulty (1: beginner, 2: intermediate, 3: advanced):');
    final levalChoice = (stdin.readLineSync() ?? '').trim();

    SessionLevel chosenLevel = SessionLevel.beginner;
    if (levalChoice == '2') {
      chosenLevel = SessionLevel.intermediate;
    } else if (levalChoice == '3') {
      chosenLevel = SessionLevel.advanced;
    }

    studyItems.add(
      ConceptTopic(
        trimmedTitle,
        chosenLevel,
        2,
        0,
      ),
    );
  }

  print('\nDo you want to mark more exercises as completed? (y/n):');
  final ans = (stdin.readLineSync() ?? '').trim().toLowerCase();
  if (ans == 'y') {
    for (int i = 0; i < studyItems.length; i++) 
    {
      final item = studyItems[i];
      if (item is ConceptTopic) 
      {
        print('$i: ${item.title} (${item.completedExercises}/${item.exercisesCount})');
      }
    }

    print('Enter topic number:');
    final index = int.tryParse((stdin.readLineSync() ?? '').trim());
    if (index != null && index >= 0 && index < studyItems.length && studyItems[index] is ConceptTopic) 
      {
        final selectedTopic = studyItems[index] as ConceptTopic;
        print('How many NEW exercises did you complete?');
        final addedCount = int.tryParse((stdin.readLineSync() ?? '').trim()) ?? 0;
        selectedTopic.copletedExercises = selectedTopic.completedExercises + addedCount;
      } 
    else 
      {
        print('Invalid topic selection. Skipping update.');
      }
  }

  stdout.writeln('Filter items with estimated minutes >=');
  final firstMin = stdin.readLineSync();
  final minMin = int.tryParse((firstMin ?? '').trim()) ?? 0;

  final totalMin = totalTimeBy
  (
    studyItems,
    (item) => item.estimatedMinutes() >= minMin,
  );

  stdout.writeln('\n--- All Study Items ---\n');
  for(final item in studyItems)
  {
    if(item is Describable)
    {
      stdout.writeln((item as Describable).summaryLine());
    }
  }

  final Set<SessionLevel> uniqueLevels = 
  {
    for (final item in studyItems)
      item.level,
  };

  final Map<SessionLevel, int> levelCounter = 
  {
    for (final level in SessionLevel.values)
      level: 0,
  };

  for (final item in studyItems)
  {
    levelCounter[item.level] = (levelCounter[item.level] ?? 0) + 1;
  }

  stdout.writeln('\n--- Study Statistics ---\n');
  stdout.writeln('Total minutes for items >= $minMin min: $totalMin\n');
  stdout.writeln('Unique levels: [${uniqueLevels.map((l) => l.name).join(', ')}]\n');
  stdout.writeln('Counts by level:');
  stdout.writeln('{');
  levelCounter.forEach((level, count) 
  {
    stdout.writeln('  SessionLevel.${level.name}: $count,');
  });
  stdout.writeln('}');

  if(studyItems.isNotEmpty)
  {
    StudyItem longestItem = studyItems[0];
    for(final item in studyItems)
    {
      if(item.estimatedMinutes() > longestItem.estimatedMinutes())
      {
        longestItem = item;
      }
    }
  
  
    final allMin = totalTimeBy(studyItems, (item) => true);
    final averageMin = allMin / studyItems.length;

    print('\n--- Bonus Stats ---');
    print('Longest item: ${longestItem.title} (${longestItem.estimatedMinutes()} min)');
    print('Average study time: ${averageMin} min');
  }
}