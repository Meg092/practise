import 'package:get/get.dart';

import 'practice_first_logic.dart';

class PracticeFirstBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PracticeFirstLogic());
  }
}