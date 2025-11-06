import 'package:get/get.dart';

import 'practice_library_logic.dart';

class PracticeLibraryBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      PracticeLibraryLogic(),
      permanent: true,
    );
  }
}
