// Dart Learning Tracker
// Author: Ahmed-Elsaman-Ahmed
 import 'dart:io';
int totalTimeBy(List<StudyItem> items,bool Function(StudyItem) predicate){
  return items.where(predicate).fold(0,(sum,item) => sum+item.estimatedMinutes());
}

enum SessionLevel{
  beginner , intermediate, advanced
}
 abstract class StudyItem {
   final String title;
   final SessionLevel level;
   StudyItem(this.title,this.level);
  int estimatedMinutes();
 }
 mixin Describable{
   String summaryLine();
 }
 class ConceptTopic extends StudyItem with Describable{
   final int exercisesCount;
   int _completedExercises=0;

   int get completedExercises => _completedExercises;
  set completedExercises(int value) {
    if (value < 0) {
      print('Warning: completed exercises cannot be negative.');
    }
    else if (value > exercisesCount) {
      print('Warning: completed exercises cannot exceed $exercisesCount.');
    }
    else {
      _completedExercises = value;
    }
  }

   ConceptTopic( String title, SessionLevel level,this.exercisesCount):super(title,level);
   @override
   int estimatedMinutes(){
      return exercisesCount*10;
   }@override
   String summaryLine() {
     return '[Topic | ${level.name}] $title — $_completedExercises/$exercisesCount done (${estimatedMinutes()} min)';
   }
   ConceptTopic copyWith({
     String? title,
     SessionLevel? level,
     int? exercisesCount,
     int? completedExercises,
   }){
     final copy = ConceptTopic( title?? this.title , level ?? this.level , exercisesCount ?? this.exercisesCount);
     copy.completedExercises=completedExercises ??this.completedExercises;
     return copy;
   }
 }
class MiniLab extends StudyItem with Describable{
  final int stepsCount;
  MiniLab( String title, SessionLevel level,this.stepsCount):super(title,level);

  @override
  int estimatedMinutes(){
    return ( stepsCount*5 ) + 10;
  }
  @override
  String summaryLine() {
    return '[Lab | ${level.name}] $title — $stepsCount steps (${estimatedMinutes()} min)';
  }
}
void addTopic(List<StudyItem> items){
   print("Enter a new topic title (or press Enter to skip):");
   String? s = stdin.readLineSync();
   if ( s!=null && s.isNotEmpty ) {
     print("Choose level: 1) beginner  2) intermediate  3) advanced");
     String? level = stdin.readLineSync();
     int level1 = int.tryParse(level ?? '') ?? 0;
     if (level1 == 1){
       items.add(ConceptTopic(s, SessionLevel.beginner, 2));
     }
     else if (level1 == 2) {
       items.add(ConceptTopic(s, SessionLevel.intermediate, 2));
     }
     else if (level1 == 3) {
       items.add(ConceptTopic(s, SessionLevel.advanced, 2));
     }
     else{
       items.add(ConceptTopic(s, SessionLevel.beginner, 2));
     }
   }

 }
void showItems(List<StudyItem> items) {
  print("--- All Study Items ---");
  for(final item in items){
    if(item is ConceptTopic){
      print(item.summaryLine());
    }
    else if(item is MiniLab ){
      print(item.summaryLine());
    }
  }
}
void markProgress(List<StudyItem> items){
  for (int i = 0; i < items.length; i++) {
    print("${i + 1}) ${items[i].title}");
  }
  print("Choose item number:");
  String? itemInput = stdin.readLineSync();
  int? itemNumber = int.tryParse(itemInput ?? '');
  if (itemNumber == null || itemNumber < 1 || itemNumber > items.length) {
    print("Invalid item number.");
    return;
  }
  final selected = items[itemNumber - 1];
  if (selected is! ConceptTopic) {
    print("This item is a lab, it has no exercises.");
    return;
  }
  //ConceptTopic
  print("How many exercises did you complete? (${selected.exercisesCount})");
  String? value = stdin.readLineSync();
  int? value1 = int.tryParse(value ?? '');
  if (value1 == null) {
    print("Invalid number.");
    return;
  }

  selected.completedExercises = value1;
  print(selected.summaryLine());

}
void showStatistics(List<StudyItem> items, int minMinutes) {
  if (items.isEmpty) {
    print("No items to analyze.");
    return;
  }
  int total = totalTimeBy(items, (item) => item.estimatedMinutes() >= minMinutes);
  print("--- Study Statistics ---");
  print("Total minutes for items >= $minMinutes min: $total");
  Set<SessionLevel> levels = items.map((i) => i.level).toSet();
  print("Unique levels: $levels");
  Map<SessionLevel, int> counts = {};
  for (final item in items) {
    if (counts.containsKey(item.level)) {
      counts[item.level] = counts[item.level]! + 1;
    } else {
      counts[item.level] = 1;
    }
  }
  print("Counts by level: $counts");
  int totalAll = totalTimeBy(items, (item) => true);
  double average = totalAll / items.length;
  print("Average study time: $average min");
  StudyItem x=items[0];
  for (final item in items) {
    if(x.estimatedMinutes()<item.estimatedMinutes()){
      x=item;
    }
  }
  print(" the highest estimated time : ${x.title} ,(${x.estimatedMinutes()} min)");
}

void deleteItem(List<StudyItem> items) {
  if(items.isEmpty){
    print("The list is empty, nothing to delete.");
    return;
  }
  for (var i = 0; i < items.length; i++) {
    print("${i + 1}) ${items[i].title}");
  }
  print("Choose item number to delete:");
  String? itemInput = stdin.readLineSync();
  int? itemNumber = int.tryParse(itemInput ?? '');

  if (itemNumber == null || itemNumber < 1 || itemNumber > items.length) {
    print("Invalid item number.");
    return;
  }
  final remove = items.removeAt(itemNumber-1);
  print("Deleted: ${remove.title}");

}
void filterByLevel(List<StudyItem> items){
  print("Choose level: 1) beginner  2) intermediate  3) advanced");
  String? level = stdin.readLineSync();
  int level1 = int.tryParse(level ?? '') ?? 0;
  if ( level1 < 1 ||  level1 > 3) {
    print("Invalid number.");
    return;
  }
  SessionLevel selectedLevel=SessionLevel.values[level1-1];
  final filtered = items.where((item) => item.level == selectedLevel).toList();
  if (filtered.isEmpty) {
    print("No items.");
    return;
    }
  for(final item in filtered){
    if(item is ConceptTopic){
      print(item.summaryLine());
    }
    else if(item is MiniLab ){
      print(item.summaryLine());
    }
  }
}
void sortItems(List<StudyItem> items){
  print("Sort by: 1) estimated time  2) level");
  String? level = stdin.readLineSync();
  int number = int.tryParse(level ?? '') ?? 0;
  if(number!=1 && number !=2){
    print("Invalid number.");
    return;
  }
  final sorted = List<StudyItem>.from(items);
  if (number==1) {
    sorted.sort((a, b) => a.estimatedMinutes().compareTo(b.estimatedMinutes()));
  }
  else{
    sorted.sort((a, b) => a.level.index.compareTo(b.level.index));
  }
  for(final item in sorted){
    if(item is ConceptTopic){
      print(item.summaryLine());
    }
    else if(item is MiniLab ){
      print(item.summaryLine());
    }
  }
}
void renameItem(List<StudyItem> items){
  print("Choose item number:");
  String? itemInput = stdin.readLineSync();
  int? itemNumber = int.tryParse(itemInput ?? '');
  if (itemNumber == null || itemNumber < 1 || itemNumber > items.length) {
    print("Invalid item number.");
    return;
  }
  final selected = items[itemNumber-1];
  if (selected is! ConceptTopic) {
    print("Only topics can be renamed.");
    return;
  }
  print("Enter the new title:");
  String? newTitle = stdin.readLineSync();
  if (newTitle == null || newTitle.isEmpty) {
    print("Title cannot be empty.");
    return;
  }
  items[itemNumber - 1] = selected.copyWith(title: newTitle);
  print("Renamed successfully.");
}
  void main() {
  ConceptTopic conceptTopic1 = ConceptTopic("Variables, Null Safety & Loops", SessionLevel.beginner, 3);
  conceptTopic1.completedExercises=2;
  ConceptTopic conceptTopic2 = ConceptTopic("Functions, OOP & Mixins", SessionLevel.intermediate, 4);
  conceptTopic2.completedExercises=1;
  MiniLab miniLab=MiniLab("Collections & Polymorphism Practice", SessionLevel.advanced, 4);
  final copy=conceptTopic1.copyWith(level:SessionLevel.intermediate);
  List<StudyItem> items=[copy,conceptTopic2,miniLab];
  bool running = true;
  while(running){
    print("\n=== Dart Learning Tracker ===");
    print("1) Show all items");
    print("2) Add new topic");
    print("3) Show statistics");
    print("4) Mark exercises as completed");
    print("5) Delete an item");
    print("6) Filter by level");
    print("7) Sort items");
    print("8) Rename a topic");
    print("0) Exit");
    print("Choose:");
    String? input = stdin.readLineSync();
    int choice = int.tryParse(input ?? '') ?? -1;
    if(choice==1){
        showItems(items);
    }
    else if(choice==2){
      addTopic(items);
    }
    else if(choice==3){
      print("Filter items with estimated minutes >=");
      String? num1=stdin.readLineSync();
      int num2 =int.tryParse(num1 ?? '') ?? 0;
      showStatistics(items,num2);
    }
    else if(choice==4){
      markProgress(items);
    }
    else if(choice==5){
      deleteItem(items);
    }
    else if(choice==6){
      filterByLevel(items);
    }
    else if(choice==7){
      sortItems(items);
    }
    else if (choice == 8) {
      renameItem(items);
    }
    else if(choice==0) {
      running=false;
      print("Goodbye!");
    }
    else {
      print("Invalid choice, try again.");
    }
  }
  }