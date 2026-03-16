import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';
import 'package:flutter_portfolio/core/utils/responsive_helper.dart';
import 'package:flutter_portfolio/shared/widgets/section_title.dart';
import 'package:flutter_portfolio/shared/widgets/fade_in_widget.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class AboutSection extends GetView<HomeController> {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Container(
      key: controller.sectionKeys[AppConstants.aboutSection],
      padding: ResponsiveHelper.screenPadding(context),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: ResponsiveHelper.contentMaxWidth(context),
          ),
          child: Column(
            children: [
              const FadeInWidget(
                child: SectionTitle(
                  title: 'About Me',
                  subtitle: 'Get to know me',
                ),
              ),
              isMobile ? _buildMobileLayout(context) : _buildDesktopLayout(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildAvatar(context)),
        const SizedBox(width: 60),
        Expanded(flex: 2, child: _buildInfo(context)),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildAvatar(context),
        const SizedBox(height: 40),
        _buildInfo(context),
      ],
    );
  }

  Widget _buildAvatar(BuildContext context) {
    return FadeInWidget(
      slideOffset: const Offset(-30, 0),
      child: Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.3),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: const Center(
          child: Icon(
            Icons.person,
            size: 100,
            color: Colors.white70,
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(BuildContext context) {
    return FadeInWidget(
      slideOffset: const Offset(30, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Who am I?',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Text(
            AppConstants.aboutDescription,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          Text(
            AppConstants.aboutDescription2,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 32),
          _buildStatCards(context),
        ],
      ),
    );
  }

  Widget _buildStatCards(BuildContext context) {
    return const Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        _StatCard(value: '2+', label: 'Years Experience'),
        _StatCard(value: '10+', label: 'Projects Completed'),
        _StatCard(value: '5+', label: 'Happy Clients'),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
