import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:typing_practice/db_practice/db_practice.dart';
import 'package:typing_practice/pages/practice_details/practice_details_binding.dart';
import 'package:typing_practice/pages/practice_details/practice_details_tidy.dart';
import 'package:typing_practice/pages/practice_details/practice_details_view.dart';
import 'package:typing_practice/pages/practice_first/practice_first_binding.dart';
import 'package:typing_practice/pages/practice_first/practice_first_view.dart';
import 'package:typing_practice/pages/practice_fourth/practice_fourth_binding.dart';
import 'package:typing_practice/pages/practice_fourth/practice_fourth_view.dart';
import 'package:typing_practice/pages/practice_library/practice_library_binding.dart';
import 'package:typing_practice/pages/practice_library/practice_library_view.dart';
import 'package:typing_practice/pages/practice_second/practice_second_binding.dart';
import 'package:typing_practice/pages/practice_second/practice_second_view.dart';
import 'package:typing_practice/pages/practice_tab/practice_tab_binding.dart';
import 'package:typing_practice/pages/practice_tab/practice_tab_view.dart';
import 'package:typing_practice/pages/practice_third/practice_third_binding.dart';
import 'package:typing_practice/pages/practice_third/practice_third_view.dart';
import 'package:typing_practice/pages/ranks/ranks_binding.dart';
import 'package:typing_practice/pages/ranks/ranks_view.dart';
import 'package:typing_practice/pages/records/records_binding.dart';
import 'package:typing_practice/pages/records/records_view.dart';

Color primaryColor = const Color(0xff1fb6ff);
Color bgColor = const Color(0xfff7f7f7);

List<String> practiceTitles = [
  "English word practice",
  "English composition practice",
  "English article practice"
];

final List<List<String>> wordsAllList = [
  [
    'apple',
    'banana',
    'computer',
    'development',
    'education',
    'flutter',
    'dart',
    'programming',
    'language',
    'practice'
  ],
  [
    'Hello world',
    'I love programming',
    'Flutter is amazing',
    'Dart is a great language',
    'Mobile development is fun',
    'Learn English every day',
    'Practice makes perfect',
    'Coding is an art',
    'Never stop learning',
    'The quick brown fox jumps over the lazy dog'
  ],
  [
    'The quick brown fox jumps over the lazy dog in the bright morning sunlight while birds chirp happily in the trees.',
    'Programming is the process of creating a set of instructions that tell a computer how to perform a specific task using various programming languages.',
    'Flutter is an open-source UI software development kit created by Google for building natively compiled applications for mobile, web, and desktop from a single codebase.',
    'Learning English requires consistent practice and exposure to the language through reading, writing, listening, and speaking activities every single day.',
    'Artificial intelligence and machine learning are transforming the way we interact with technology and solving complex problems across various industries worldwide.',
    'The beautiful sunset painted the sky with vibrant shades of orange, pink, and purple as the waves gently crashed against the sandy shore below.',
    'Effective communication skills are essential for success in both personal and professional relationships in our increasingly interconnected global society.',
    'Regular exercise and a balanced diet are crucial for maintaining good physical and mental health throughout all stages of life from childhood to old age.',
    'Climate change represents one of the most significant challenges facing humanity today, requiring immediate action and international cooperation to address.',
    'The development of renewable energy sources such as solar, wind, and hydroelectric power is vital for creating a sustainable future for generations to come.'
  ]
];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => DBPractice().init());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: Waves,
      initialRoute: '/',
      theme: ThemeData(
          useMaterial3: true,
          primaryColor: primaryColor,
          scaffoldBackgroundColor: bgColor,
          colorScheme: ColorScheme.light(
            primary: primaryColor,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 20,
            ),
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.black,
            selectedLabelStyle: TextStyle(
              fontWeight: FontWeight.bold,
            ),
            elevation: 0,
            backgroundColor: Colors.white,
          )),
    );
  }
}
List<GetPage<dynamic>> Waves = [
  GetPage(name: '/', page: () => PracticeLibraryView(), binding: PracticeLibraryBinding()),
  GetPage(name: '/practiceTab', page: () => PracticeTabPage(), binding: PracticeTabBinding()),
  GetPage(name: '/practiceFirst', page: () => PracticeFirstPage(), binding: PracticeFirstBinding()),
  GetPage(name: '/practiceSecond', page: () => PracticeSecondPage(), binding: PracticeSecondBinding()),
  GetPage(name: '/practiceThird', page: () => PracticeThirdPage(), binding: PracticeThirdBinding()),
  GetPage(name: '/practiceFourth', page: () => PracticeFourthPage(), binding: PracticeFourthBinding()),
  GetPage(name: '/practiceDetails', page: () => PracticeDetailsPage(), binding: PracticeDetailsBinding()),
  GetPage(name: '/practiceDetailTidy', page: () => PracticeDetailsTidy()),
  GetPage(name: '/records', page: () => RecordsPage(), binding: RecordsBinding()),
  GetPage(name: '/ranks', page: () => RanksPage(), binding: RanksBinding()),
];
