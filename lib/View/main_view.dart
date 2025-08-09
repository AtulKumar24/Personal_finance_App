import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:personal_finance_app/View/profile_page.dart';
import '../View-Model/auth_viewmodel.dart';
import 'analysis.dart';
import 'home_page.dart';
import 'ai_view.dart';
import 'auth_view.dart';

class MainView extends StatelessWidget {
  final selectedIndex = 0.obs;
  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    // Put AuthViewModel here to ensure services are initialized
    final authViewModel = Get.put(AuthViewModel());

    return Scaffold(
      body: PageView(
        controller: pageController,
        onPageChanged: (index) => selectedIndex.value = index,
        children: [
          HomeView(),
          AiView(),
          AnalysisView(),
          Obx(() => authViewModel.currentUser.value != null
              ? ProfileView()
              : AuthView()),
        ],
      ),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        backgroundColor: const Color(0xff202A38),
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex.value,
        onTap: (index) {
          selectedIndex.value = index;
          pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.psychology), label: 'AI Guide'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Analytics'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      )),
    );
  }
}