import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:typing_practice/pages/practice_first/practice_first_view.dart';
import 'package:typing_practice/pages/practice_fourth/practice_fourth_view.dart';
import 'package:typing_practice/pages/practice_second/practice_second_view.dart';
import 'package:typing_practice/pages/practice_third/practice_third_view.dart';

import 'practice_tab_logic.dart';

class PracticeTabPage extends GetView<PracticeTabLogic> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        children: [
          PracticeFirstPage(),
          // PracticeSecondPage(),
          PracticeThirdPage(),
          PracticeFourthPage()
        ],
      ),
      bottomNavigationBar: Obx(()=>_navPraBars()),
    );
  }

  Widget _navPraBars() {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(
          icon: Image.asset('assets/item0Grey.png',fit: BoxFit.cover,width: 22,height: 22,),
          activeIcon:Image.asset('assets/item0Light.png',fit: BoxFit.cover,width: 22,height: 22,),
          label: 'Home',
        ),
        // BottomNavigationBarItem(
        //   icon: Image.asset('assets/item1Grey.png',fit: BoxFit.cover,width: 22,height: 22,),
        //   activeIcon:Image.asset('assets/item1Light.png',fit: BoxFit.cover,width: 22,height: 22,),
        //   label: 'Practice',
        // ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/item2Grey.png',fit: BoxFit.cover,width: 22,height: 22,),
          activeIcon:Image.asset('assets/item2Light.png',fit: BoxFit.cover,width: 22,height: 22,),
          label: 'Challenge',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/item3Grey.png',fit: BoxFit.cover,width: 22,height: 22,),
          activeIcon:Image.asset('assets/item3Light.png',fit: BoxFit.cover,width: 22,height: 22,),
          label: 'Setting',
        ),
      ],
      currentIndex: controller.currentIndex.value,
      onTap: (index) {
        controller.currentIndex.value = index;
        controller.pageController.jumpToPage(index);
      },
    );
  }
}
