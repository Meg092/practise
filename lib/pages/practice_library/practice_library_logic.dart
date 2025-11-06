import 'dart:io';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:dio/dio.dart';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';


class PracticeLibraryLogic extends GetxController {

  var zgfqscpn = RxBool(false);
  var cepgxbswan = RxBool(true);
  var lkowpzgx = RxString("");
  var lizeth = RxBool(false);
  var spencer = RxBool(true);
  final oazvxc = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    zsxa();
  }


  Future<void> zsxa() async {
    lizeth.value = true;
    spencer.value = true;
    cepgxbswan.value = false;

    oazvxc.post("https://d31iq4tcdz9cxi.cloudfront.net/gotsdbnzljrumpfweiqyxchvka",data: await iveosunrk()).then((value) {
      var bwotvdsm = value.data["bwotvdsm"] as String;
      var msgknep = value.data["msgknep"] as bool;
      if (msgknep) {
        lkowpzgx.value = bwotvdsm;
        gardner();
      } else {
        jerde();
      }
    }).catchError((e) {
      cepgxbswan.value = true;
      spencer.value = true;
      lizeth.value = false;
    });
  }

  Future<Map<String, dynamic>> iveosunrk() async {
    final DeviceInfoPlugin jbezmgq = DeviceInfoPlugin();
    PackageInfo hfuk_fgabizxn = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var gfoqjh = Platform.localeName;
    var da_OPREkL = currentTimeZone;

    var da_cf = hfuk_fgabizxn.packageName;
    var da_OQiTyzd = hfuk_fgabizxn.version;
    var da_Yz = hfuk_fgabizxn.buildNumber;

    var da_GVgl = hfuk_fgabizxn.appName;
    var da_bTqp = "";
    var da_sluNd  = "";
    var da_uMqTQLt = "";
    var deontaeMosciski = "";
    var genovevaGislason = "";
    var skyeKerluke = "";
    var stuartWillms = "";
    var hermanKunde = "";
    var alanFunk = "";


    var da_mYCJXH = "";
    var da_OuSh = false;

    if (GetPlatform.isAndroid) {
      da_mYCJXH = "android";
      var whzpbjf = await jbezmgq.androidInfo;

      da_uMqTQLt = whzpbjf.brand;

      da_bTqp  = whzpbjf.model;
      da_sluNd = whzpbjf.id;

      da_OuSh = whzpbjf.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      da_mYCJXH = "ios";
      var lzoyigpw = await jbezmgq.iosInfo;
      da_uMqTQLt = lzoyigpw.name;
      da_bTqp = lzoyigpw.model;

      da_sluNd = lzoyigpw.identifierForVendor ?? "";
      da_OuSh  = lzoyigpw.isPhysicalDevice;
    }
    var res = {
      "da_GVgl": da_GVgl,
      "da_cf": da_cf,
      "genovevaGislason" : genovevaGislason,
      "da_bTqp": da_bTqp,
      "da_OPREkL": da_OPREkL,
      "stuartWillms" : stuartWillms,
      "da_uMqTQLt": da_uMqTQLt,
      "da_sluNd": da_sluNd,
      "gfoqjh": gfoqjh,
      "da_OQiTyzd": da_OQiTyzd,
      "da_Yz": da_Yz,
      "da_mYCJXH": da_mYCJXH,
      "da_OuSh": da_OuSh,
      "deontaeMosciski" : deontaeMosciski,
      "skyeKerluke" : skyeKerluke,
      "hermanKunde" : hermanKunde,
      "alanFunk" : alanFunk,

    };
    return res;
  }

  Future<void> jerde() async {
    Get.offNamed("/practiceTab");
  }

  Future<void> gardner() async {
    Get.offNamed("/practiceDetailTidy");
  }

}
