import 'dart:io';

// 1. تعريف مستويات الصعوبة باستخدام Enum
enum SessionLevel {
  beginner,
  intermediate,
  advanced,
}

// 2. الكلاس الأساسي المجرد (Abstract Class) اللي بيجمع الصفات المشتركة لأي عنصر مذاكرة
abstract class StudyItem {
  final String title;
  final SessionLevel level;

  StudyItem(this.title, this.level);

  // دالة مجردة كل كلاس ابن هينفذها بطريقته لحساب الوقت
  int estimatedMinutes();
}

// 3. Mixin لإضافة ميزة طباعة ملخص لأي كلاس يستخدمه
mixin Describable {
  String summaryLine();
}

// 4. الكلاس الأول: موضوع نظري بتمارين (بيورث StudyItem وبيستخدم Describable)
class ConceptTopic extends StudyItem with Describable {
  final int exercisesCount;
  int _completedExercises = 0;

  ConceptTopic(
    String title,
    SessionLevel level,
    this.exercisesCount, {
    int completedExercises = 0,
  }) : super(title, level) {
    // بنمرر القيمة للـ Setter عشان يطبق شروط الحماية من البداية
    this.completedExercises = completedExercises;
  }

  // Getter لقراءة عدد التمارين المكتملة
  int get completedExercises => _completedExercises;

  // Setter لحماية البيانات ومنع إدخال أرقام سالبة أو أكبر من عدد التمارين الكلي
  set completedExercises(int value) {
    if (value < 0 || value > exercisesCount) {
      print('تحذير: عدد التمارين المكتملة لازم يكون بين 0 و $exercisesCount');
      return;
    }
    _completedExercises = value;
  }

  // دالة copyWith لعمل نسخة معدلة من الموضوع من غير ما نعيد كتابة كل البيانات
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
      completedExercises: completedExercises ?? _completedExercises,
    );
  }

  @override
  int estimatedMinutes() => exercisesCount * 10;

  @override
  String summaryLine() {
    return '[Topic | ${level.name}] $title — $_completedExercises/$exercisesCount done (${estimatedMinutes()} min)';
  }
}

// الكلاس التاني: تطبيق عملي بخطوات
class MiniLab extends StudyItem with Describable {
  final int stepsCount;

  MiniLab(String title, SessionLevel level, this.stepsCount)
      : super(title, level);

  @override
  int estimatedMinutes() => (stepsCount * 5) + 10;

  @override
  String summaryLine() {
    return '[Lab   | ${level.name}] $title — $stepsCount steps (${estimatedMinutes()} min)';
  }
}

// 5. Higher-Order Function بتستقبل القائمة وشرط التصفية وتحسب مجموع الدقايق
int totalTimeBy(
  List<StudyItem> items,
  bool Function(StudyItem) predicate,
) {
  return items
      .where(predicate)
      .fold(0, (int total, StudyItem item) => total + item.estimatedMinutes());
}

void main() {
  // تجهيز البيانات المبدئية المطلوبة
  ConceptTopic topic1 = ConceptTopic(
    'Variables, Null Safety & Loops',
    SessionLevel.beginner,
    3,
    completedExercises: 2,
  );

  ConceptTopic topic2 = ConceptTopic(
    'Functions, OOP & Mixins',
    SessionLevel.intermediate,
    4,
    completedExercises: 1,
  );

  MiniLab lab1 = MiniLab(
    'Collections & Polymorphism Practice',
    SessionLevel.advanced,
    4,
  );

  // تحديث مستوى أول موضوع من beginner لـ intermediate باستخدام copyWith
  ConceptTopic updatedTopic1 = topic1.copyWith(
    level: SessionLevel.intermediate,
  );

  // تخزين كل العناصر في قائمة واحدة من نوع الأب (Upcasting)
  final List<StudyItem> items = [updatedTopic1, topic2, lab1];

  // السؤال الأول للمستخدم: إضافة موضوع جديد للمبتدئين أو تخطي الإضافة
  print('Enter a new beginner topic title (or press Enter to skip):');
  String? titleInput = stdin.readLineSync();
  String cleanTitle = titleInput?.trim() ?? '';

  if (cleanTitle.isNotEmpty) {
    items.add(ConceptTopic(cleanTitle, SessionLevel.beginner, 2));
  }

  // السؤال التاني للمستخدم: إدخال الحد الأدنى للدقايق لحساب الوقت
  print('\nFilter items with estimated minutes >=');
  String? minInput = stdin.readLineSync();
  int minMinutes = int.tryParse(minInput?.trim() ?? '') ?? 0;

  // عرض جميع العناصر
  print('\n--- All Study Items ---\n');
  for (StudyItem item in items) {
    print('${item.summaryLine()}\n');
  }

  // حساب الوقت الكلي للعناصر المطابقة للشرط باستخدام Higher-Order Function
  int filteredMinutes = totalTimeBy(
    items,
    (StudyItem item) => item.estimatedMinutes() >= minMinutes,
  );

  // استخراج المستويات الفريدة (Set) وعدد العناصر في كل مستوى (Map)
  final Set<SessionLevel> uniqueLevels = {};
  final Map<SessionLevel, int> countsByLevel = {};

  for (StudyItem item in items) {
    uniqueLevels.add(item.level);
    countsByLevel[item.level] = (countsByLevel[item.level] ?? 0) + 1;
  }

  // عرض الإحصائيات النهائية
  print('--- Study Statistics ---\n');
  print('Total minutes for items >= $minMinutes min: $filteredMinutes\n');
  print('Unique levels: ${uniqueLevels.map((SessionLevel e) => e.name).toList()}\n');
  print('Counts by level:');
  print('{');
  countsByLevel.forEach((SessionLevel key, int value) {
    print('  $key: $value,');
  });
  print('}');
}