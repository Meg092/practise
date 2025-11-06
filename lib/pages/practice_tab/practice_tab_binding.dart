import 'package:get/get.dart';
import 'package:typing_practice/pages/practice_first/practice_first_logic.dart';
import 'package:typing_practice/pages/practice_second/practice_second_logic.dart';

import '../practice_fourth/practice_fourth_logic.dart';
import '../practice_third/practice_third_logic.dart';
import 'practice_tab_logic.dart';

class PracticeTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PracticeTabLogic());
    Get.lazyPut(() => PracticeFirstLogic());
    Get.lazyPut(() => PracticeSecondLogic());
    Get.lazyPut(() => PracticeThirdLogic());
    Get.lazyPut(() => PracticeFourthLogic());
  }
}