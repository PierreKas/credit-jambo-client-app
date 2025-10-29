import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:credit_jambo_app/controllers/base_layout_controller.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';

class BaseLayout extends StatelessWidget {
  const BaseLayout({super.key});

  final List<Widget> pages = const [
    // Home(),
    // Quick(),
    // Analytics(),
    // Packages(),
    // Support(),
  ];

  @override
  Widget build(BuildContext context) {
    final BaseLayoutController controller = Get.put(BaseLayoutController());

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.whiteColor,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.flash_on_outlined),
              label: 'Quick',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.card_giftcard_outlined),
              label: 'Packages',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.support_agent_outlined),
              label: 'Support',
            ),
          ],
          currentIndex: controller.selectedIndex.value,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.gray3Color.withOpacity(0.5),
          onTap: controller.changeTabIndex,
        ),
      ),
    );
  }
}
