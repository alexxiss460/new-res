import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';
import 'package:flutter_portfolio/core/utils/responsive_helper.dart';
import 'package:flutter_portfolio/shared/widgets/gradient_button.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class HeroSection extends GetView<HomeController> {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Container(
      key: controller.sectionKeys[AppConstants.heroSection],
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height - 80,
      ),
      padding: ResponsiveHelper.screenPadding(context),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildGreeting(context),
            const SizedBox(height: 16),
            _buildName(context, isMobile),
            const SizedBox(height: 20),
            _buildAnimatedTitle(context, isMobile),
            const SizedBox(height: 24),
            _buildSubtitle(context, isMobile),
            const SizedBox(height: 40),
            _buildActionButtons(context),
            const SizedBox(height: 40),
            _buildSocialLinks(),
          ],
        ),
      ),
    );
  }

  Widget _buildGreeting(BuildContext context) {
    return Text(
      'Hello, I\'m',
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.w500,
            fontSize: 18,
          ),
    );
  }

  Widget _buildName(BuildContext context, bool isMobile) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
      ).createShader(bounds),
      child: Text(
        AppConstants.name,
        style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: isMobile ? 36 : 56,
              color: Colors.white,
            ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildAnimatedTitle(BuildContext context, bool isMobile) {
    return SizedBox(
      height: isMobile ? 40 : 50,
      child: AnimatedTextKit(
        repeatForever: true,
        animatedTexts: [
          TypewriterAnimatedText(
            AppConstants.title,
            textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: isMobile ? 20 : 28,
                  color: AppTheme.textSecondary,
                ),
            speed: const Duration(milliseconds: 80),
          ),
          TypewriterAnimatedText(
            'Mobile App Developer',
            textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: isMobile ? 20 : 28,
                  color: AppTheme.textSecondary,
                ),
            speed: const Duration(milliseconds: 80),
          ),
          TypewriterAnimatedText(
            'UI/UX Enthusiast',
            textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: isMobile ? 20 : 28,
                  color: AppTheme.textSecondary,
                ),
            speed: const Duration(milliseconds: 80),
          ),
        ],
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context, bool isMobile) {
    return SizedBox(
      width: isMobile ? double.infinity : 600,
      child: Text(
        AppConstants.subtitle,
        style: Theme.of(context).textTheme.bodyLarge,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        GradientButton(
          text: 'View Projects',
          icon: Icons.work_outline,
          onPressed: () =>
              controller.scrollToSection(AppConstants.projectsSection),
        ),
        GradientButton(
          text: 'Contact Me',
          icon: Icons.mail_outline,
          isOutlined: true,
          onPressed: () =>
              controller.scrollToSection(AppConstants.contactSection),
        ),
      ],
    );
  }

  Widget _buildSocialLinks() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialIcon(
          icon: FontAwesomeIcons.github,
          url: AppConstants.githubUrl,
        ),
        SizedBox(width: 20),
        _SocialIcon(
          icon: FontAwesomeIcons.linkedin,
          url: AppConstants.linkedinUrl,
        ),
        SizedBox(width: 20),
        _SocialIcon(
          icon: FontAwesomeIcons.twitter,
          url: AppConstants.twitterUrl,
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final String url;

  const _SocialIcon({required this.icon, required this.url});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isHovered
              ? AppTheme.primaryColor.withOpacity(0.15)
              : Colors.transparent,
          border: Border.all(
            color: _isHovered
                ? AppTheme.primaryColor
                : AppTheme.dividerColor,
          ),
        ),
        child: Icon(
          widget.icon,
          color: _isHovered
              ? AppTheme.primaryColor
              : AppTheme.textSecondary,
          size: 20,
        ),
      ),
    );
  }
}
