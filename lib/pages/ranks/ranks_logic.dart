import 'package:get/get.dart';

import '../../db_practice/db_practice.dart';
import '../../db_practice/practice_entity.dart';

class RanksLogic extends GetxController {

  DBPractice dbPractice = Get.find();

  int type = Get.arguments;

  var list = <PracticeEntity>[].obs;

  void getData() async {
    var result = await dbPractice.getPracticeAllData();
    result = result.where((element) => element.type == type).toList();
    result.sort((a, b) => a.usedSecond.compareTo(b.usedSecond));
    list.value = result;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

}
