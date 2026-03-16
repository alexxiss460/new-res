import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';
import 'package:flutter_portfolio/core/utils/responsive_helper.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class NavBar extends GetView<HomeController> {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor.withOpacity(0.9),
        border: const Border(
          bottom: BorderSide(color: AppTheme.dividerColor, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(context),
          if (isMobile)
            _buildMenuButton(context)
          else
            _buildNavLinks(context),
        ],
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
      ).createShader(bounds),
      child: Text(
        '<${AppConstants.name.split(' ').first} />',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu, color: AppTheme.textPrimary),
      onPressed: () => _showMobileMenu(context),
    );
  }

  Widget _buildNavLinks(BuildContext context) {
    return Obx(() => Row(
          children: _navItems
              .asMap()
              .entries
              .map((entry) => _buildNavItem(
                    context,
                    entry.value['label']!,
                    entry.value['section']!,
                    entry.key,
                  ))
              .toList(),
        ));
  }

  Widget _buildNavItem(
    BuildContext context,
    String label,
    String section,
    int index,
  ) {
    final isActive = controller.activeSection.value == section;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: () => controller.scrollToSection(section),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: isActive
                      ? AppTheme.primaryColor
                      : AppTheme.textSecondary,
                  fontWeight:
                      isActive ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isActive ? 20 : 0,
                height: 2,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: _navItems
              .map((item) => ListTile(
                    title: Text(
                      item['label']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      controller.scrollToSection(item['section']!);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  List<Map<String, String>> get _navItems => [
        {'label': 'Home', 'section': AppConstants.heroSection},
        {'label': 'About', 'section': AppConstants.aboutSection},
        {'label': 'Skills', 'section': AppConstants.skillsSection},
        {'label': 'Projects', 'section': AppConstants.projectsSection},
        {'label': 'Contact', 'section': AppConstants.contactSection},
      ];
}
