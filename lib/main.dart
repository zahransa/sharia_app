import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const ShariaApp());
}

class ShariaApp extends StatelessWidget {
  const ShariaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'منصة طالب الشريعة',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),

      // 🔹 Arabic / RTL for the whole app
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // 🔹 Force RTL direction globally
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },

      home: const YearsScreen(),
    );
  }
}

/// =======================
///      DATA MODELS
/// =======================

/// سنة → فصول
class YearPlan {
  final int yearNumber;
  final List<SemesterPlan> semesters;

  YearPlan({required this.yearNumber, required this.semesters});
}

/// فصل → مواد
class SemesterPlan {
  final int semesterNumber; // 1 أو 2
  final List<String> subjects;

  SemesterPlan({required this.semesterNumber, required this.subjects});
}

/// محتوى الدروس
class Lesson {
  final String title;
  final String content;

  Lesson({required this.title, required this.content});
}

/// وحدة (مثلاً: الحديث الصحيح) → دروس
class UnitPlan {
  final String title;
  final List<Lesson> lessons;

  UnitPlan({required this.title, required this.lessons});
}

/// =======================
///      CURRICULUM
/// =======================

final List<YearPlan> curriculum = [
  YearPlan(
    yearNumber: 1,
    semesters: [
      SemesterPlan(
        semesterNumber: 1,
        subjects: [
          'القرآن الكريم (حفظ وتلاوة)',
          'اللغة العربية',
          'اللغة الإنجليزية (المستوى الأول)',
          'فقه العبادات',
          'علوم الحديث (واحدة علي)',
          'العقيدة: الإلهيات',
          'تاريخ التشريع',
          'فقه السيرة',
          'آداب إسلامية',
        ],
      ),
      SemesterPlan(
        semesterNumber: 2,
        subjects: [
          'القرآن الكريم (حفظ وتلاوة)',
          'اللغة العربية',
          'اللغة الإنجليزية (المستوى الأول)',
          'فقه العبادات',
          'علوم الحديث (واحدة علي)',
          'أصول الفقه',
          'فقه السيرة',
          'آداب إسلامية',
          'مدخل إلى دراسة القانون',
        ],
      ),
    ],
  ),
  YearPlan(
    yearNumber: 2,
    semesters: [
      SemesterPlan(semesterNumber: 1, subjects: []),
      SemesterPlan(semesterNumber: 2, subjects: []),
    ],
  ),
  YearPlan(
    yearNumber: 3,
    semesters: [
      SemesterPlan(semesterNumber: 1, subjects: []),
      SemesterPlan(semesterNumber: 2, subjects: []),
    ],
  ),
  YearPlan(
    yearNumber: 4,
    semesters: [
      SemesterPlan(semesterNumber: 1, subjects: []),
      SemesterPlan(semesterNumber: 2, subjects: []),
    ],
  ),
];

/// =======================
///  CONTENT: علوم الحديث
/// =======================

final Map<String, List<UnitPlan>> subjectUnits = {
  'علوم الحديث (واحدة علي)': [
    UnitPlan(
      title: 'الوحدة 1: الحديث الصحيح',
      lessons: [
        Lesson(
          title: 'تعريف الحديث الصحيح',
          content: '''
الحديث الصحيح هو: ما اتصل سنده بنقل العدل الضابط عن مثله إلى منتهاه، من غير شذوذ ولا علّة.

معنى ذلك:
- أن سلسلة الرواة متصلة.
- وأن كل راوٍ مسلم، بالغ، عاقل، تقي.
- وأن الراوي يحفظ ما يروي أو يضبط كتابه.
- ولا يخالف من هو أوثق منه.
- ولا توجد علّة خفية تضعف الحديث.

الصحيح هو أعلى درجات القبول في الحديث النبوي.
''',
        ),
        Lesson(
          title: 'شروط الحديث الصحيح',
          content: '''
شروط الحديث الصحيح خمسة:

1) اتصال السند:
   أن يكون كل راوٍ قد سمع الحديث ممن فوقه، بلا انقطاع.

2) عدالة الرواة:
   أن يكون الراوي:
   - مسلمًا
   - بالغًا
   - عاقلًا
   - تقيًّا
   - صاحب مروءة.

3) ضبط الرواة:
   إما ضبط صدر (يحفظ جيدًا)، أو ضبط كتاب (يحفظ كتابه من التغيير).

4) عدم الشذوذ:
   ألا يخالف الراوي الثقة من هو أوثق منه أو جماعة الثقات.

5) عدم العلّة:
   ألا توجد علّة خفية تقدح في صحة الحديث، لا يعرفها إلا الأئمة المتقنون.

إذا توفرت هذه الشروط الخمسة كان الحديث صحيحًا لذاته.
''',
        ),
        Lesson(
          title: 'مثال تطبيقي على الحديث الصحيح',
          content: '''
من أمثلة الحديث الصحيح ما أخرجه البخاري في الحديث المشهور:

"إنما الأعمال بالنيات، وإنما لكل امرئ ما نوى..."

سنده عند البخاري:
الحميدي → سفيان → يحيى بن سعيد → محمد بن إبراهيم → علقمة بن وقاص → عمر رضي الله عنه → النبي ﷺ.

هذا الحديث صحيح لأنه:
- سنده متصل.
- رواته كلهم عدول ثقات.
- ضابطون لما يروون.
- لم يخالفوا من هو أوثق منهم.
- لم تُعرف فيه علّة قادحة.

لذلك يُعد من أصح الأحاديث في السنة النبوية.
''',
        ),
        Lesson(
          title: 'الصحيح عند البخاري ومسلم',
          content: '''
البخاري ومسلم رحمهما الله لم يذكرا في صحيحيهما كل حديث صحيح، لكن ما ذكراه فقد التزما فيه أعلى شروط الصحة.

من أقوالهما:
- قال البخاري: "ما أدخلت في كتابي هذا إلا ما صح."
- ومع ذلك، اتفق العلماء على أن خارج الصحيحين أحاديث صحيحة كثيرة.

عدد الأحاديث (تقريبًا):
- صحيح البخاري: نحو 7275 حديثًا بالمكرر، وحوالي 4000 بلا تكرار.
- صحيح مسلم: نحو 12000 بالمكرر، وحوالي 4000 بلا تكرار.

ولهذا كان الصحيحان أصح الكتب بعد كتاب الله تعالى.
''',
        ),
        Lesson(
          title: 'الصحيح لذاته والصحيح لغيره',
          content: '''
الصحيح لذاته:
هو الحديث الذي استوفى شروط الصحة الخمسة في نفسه:
- اتصال السند
- عدالة الرواة
- ضبط الرواة
- عدم الشذوذ
- عدم العلّة

الصحيح لغيره:
هو حديث حسن في الأصل، ثم جاءته شواهد أو متابعات من طرق أخرى تقوّيه، فارتقى من الحسن إلى الصحيح.

الخلاصة:
- الصحيح لذاته أعلى درجة.
- الصحيح لغيره دونه بقليل، لكنه مقبول ويُحتج به.
''',
        ),
      ],
    ),
  ],
};

/// =======================
///        SCREENS
/// =======================

/// شاشة اختيار السنة
class YearsScreen extends StatelessWidget {
  const YearsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مقررات برنامج الشريعة'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: curriculum.length,
        itemBuilder: (context, index) {
          final year = curriculum[index];
          final title = 'مقرر السنة ${year.yearNumber}';
          return Card(
            child: ListTile(
              title: Text(title, textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_back_ios_new),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SemestersScreen(yearPlan: year),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// شاشة الفصول (فصل أول / فصل ثاني)
class SemestersScreen extends StatelessWidget {
  final YearPlan yearPlan;

  const SemestersScreen({super.key, required this.yearPlan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('السنة ${yearPlan.yearNumber}'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: yearPlan.semesters.length,
        itemBuilder: (context, index) {
          final sem = yearPlan.semesters[index];
          final title =
              sem.semesterNumber == 1 ? 'الفصل الأول' : 'الفصل الثاني';
          return Card(
            child: ListTile(
              title: Text(title, textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_back_ios_new),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SubjectsScreen(yearPlan: yearPlan, semesterPlan: sem),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// شاشة المواد داخل الفصل
class SubjectsScreen extends StatelessWidget {
  final YearPlan yearPlan;
  final SemesterPlan semesterPlan;

  const SubjectsScreen({
    super.key,
    required this.yearPlan,
    required this.semesterPlan,
  });

  @override
  Widget build(BuildContext context) {
    final title = semesterPlan.semesterNumber == 1
        ? 'السنة ${yearPlan.yearNumber} - الفصل الأول'
        : 'السنة ${yearPlan.yearNumber} - الفصل الثاني';

    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: semesterPlan.subjects.isEmpty
            ? const Center(
                child: Text(
                  'لم يتم إضافة المواد بعد.\nسيتم الإضافة قريبًا إن شاء الله.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: semesterPlan.subjects.length,
                itemBuilder: (context, index) {
                  final subjectName = semesterPlan.subjects[index];
                  return Card(
                    child: ListTile(
                      title: Text(subjectName, textAlign: TextAlign.right),
                      trailing: const Icon(Icons.arrow_back_ios_new),
                      onTap: () {
                        final units = subjectUnits[subjectName];

                        if (units == null || units.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'المحتوى لهذه المادة سيُضاف قريبًا إن شاء الله.',
                              ),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UnitsScreen(
                                subjectName: subjectName,
                                units: units,
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}

/// شاشة الوحدات داخل المادة
class UnitsScreen extends StatelessWidget {
  final String subjectName;
  final List<UnitPlan> units;

  const UnitsScreen({
    super.key,
    required this.subjectName,
    required this.units,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subjectName),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: units.length,
        itemBuilder: (context, index) {
          final unit = units[index];
          return Card(
            child: ListTile(
              title: Text(unit.title, textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_back_ios_new),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LessonsScreen(unit: unit),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// شاشة قائمة الدروس في الوحدة
class LessonsScreen extends StatelessWidget {
  final UnitPlan unit;

  const LessonsScreen({super.key, required this.unit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(unit.title, textAlign: TextAlign.right),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: unit.lessons.length,
        itemBuilder: (context, index) {
          final lesson = unit.lessons[index];
          return Card(
            child: ListTile(
              title: Text(lesson.title, textAlign: TextAlign.right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LessonScreen(lesson: lesson),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// شاشة عرض درس واحد
/// شاشة عرض درس واحد
class LessonScreen extends StatelessWidget {
  final Lesson lesson;

  const LessonScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          lesson.title,
          textAlign: TextAlign.right,
        ),
        centerTitle: true,
      ),
      // 🔹 استخدمنا ListView بدل SingleChildScrollView
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Align(
            alignment: Alignment.topRight,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 900, // يبقي النص في عمود جميل للقراءة
              ),
              child: Text(
                lesson.content,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 20,
                  height: 1.8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

