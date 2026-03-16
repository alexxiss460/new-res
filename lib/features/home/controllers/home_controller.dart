import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';

class HomeController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final RxString activeSection = AppConstants.heroSection.obs;

  final Map<String, GlobalKey> sectionKeys = {
    AppConstants.heroSection: GlobalKey(),
    AppConstants.aboutSection: GlobalKey(),
    AppConstants.skillsSection: GlobalKey(),
    AppConstants.projectsSection: GlobalKey(),
    AppConstants.contactSection: GlobalKey(),
  };

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  void scrollToSection(String section) {
    final key = sectionKeys[section];
    if (key?.currentContext == null) return;

    Scrollable.ensureVisible(
      key!.currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  void _onScroll() {
    final sections = [
      AppConstants.heroSection,
      AppConstants.aboutSection,
      AppConstants.skillsSection,
      AppConstants.projectsSection,
      AppConstants.contactSection,
    ];

    for (final section in sections.reversed) {
      final key = sectionKeys[section];
      if (key?.currentContext == null) continue;

      final box = key!.currentContext!.findRenderObject() as RenderBox?;
      if (box == null) continue;

      final position = box.localToGlobal(Offset.zero);
      if (position.dy <= 200) {
        activeSection.value = section;
        return;
      }
    }
  }
}
