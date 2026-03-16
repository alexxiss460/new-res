import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/shared/widgets/nav_bar.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';
import 'package:flutter_portfolio/features/home/widgets/hero_section.dart';
import 'package:flutter_portfolio/features/home/widgets/footer_section.dart';
import 'package:flutter_portfolio/features/about/widgets/about_section.dart';
import 'package:flutter_portfolio/features/skills/widgets/skills_section.dart';
import 'package:flutter_portfolio/features/projects/widgets/projects_section.dart';
import 'package:flutter_portfolio/features/contact/widgets/contact_section.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Stack(
        children: [
          _buildBackground(),
          _buildContent(),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(),
          ),
          _buildScrollToTopButton(),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Positioned.fill(
      child: CustomPaint(painter: _BackgroundPainter()),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: const Column(
        children: [
          SizedBox(height: 80),
          HeroSection(),
          SizedBox(height: 80),
          AboutSection(),
          SizedBox(height: 80),
          SkillsSection(),
          SizedBox(height: 80),
          ProjectsSection(),
          SizedBox(height: 80),
          ContactSection(),
          SizedBox(height: 60),
          FooterSection(),
        ],
      ),
    );
  }

  Widget _buildScrollToTopButton() {
    return Positioned(
      bottom: 30,
      right: 30,
      child: Obx(() {
        final showButton =
            controller.activeSection.value != 'hero';
        return AnimatedOpacity(
          opacity: showButton ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: showButton
              ? FloatingActionButton.small(
                  onPressed: () => controller.scrollToSection('hero'),
                  backgroundColor: AppTheme.primaryColor,
                  child: const Icon(Icons.arrow_upward, size: 20),
                )
              : const SizedBox.shrink(),
        );
      }),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    paint.shader = RadialGradient(
      center: const Alignment(-0.8, -0.6),
      radius: 1.2,
      colors: [
        AppTheme.primaryColor.withOpacity(0.05),
        Colors.transparent,
      ],
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    paint.shader = RadialGradient(
      center: const Alignment(0.8, 0.4),
      radius: 1.0,
      colors: [
        AppTheme.secondaryColor.withOpacity(0.03),
        Colors.transparent,
      ],
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
