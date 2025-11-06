import 'package:get/get.dart';
import 'package:typing_practice/db_practice/db_practice.dart';
import 'package:typing_practice/db_practice/practice_entity.dart';

class RecordsLogic extends GetxController {

  DBPractice dbPractice = Get.find();

  int type = Get.arguments;

  var list = <PracticeEntity>[].obs;

  void getData() async {
    var result = await dbPractice.getPracticeAllData();
    result = result.where((element) => element.type == type).toList();
    list.value = result;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

}
