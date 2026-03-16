import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';
import 'package:flutter_portfolio/core/utils/responsive_helper.dart';
import 'package:flutter_portfolio/shared/widgets/section_title.dart';
import 'package:flutter_portfolio/shared/widgets/fade_in_widget.dart';
import 'package:flutter_portfolio/shared/widgets/gradient_button.dart';
import 'package:flutter_portfolio/features/contact/controllers/contact_controller.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    final contactController = Get.put(ContactController());
    final isMobile = ResponsiveHelper.isMobile(context);

    return Container(
      key: homeController.sectionKeys[AppConstants.contactSection],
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
                  title: 'Get In Touch',
                  subtitle: 'Contact me',
                ),
              ),
              isMobile
                  ? _buildMobileLayout(context, contactController)
                  : _buildDesktopLayout(context, contactController),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    ContactController controller,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildContactInfo(context, controller)),
        const SizedBox(width: 60),
        Expanded(child: _buildContactForm(context, controller)),
      ],
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    ContactController controller,
  ) {
    return Column(
      children: [
        _buildContactInfo(context, controller),
        const SizedBox(height: 40),
        _buildContactForm(context, controller),
      ],
    );
  }

  Widget _buildContactInfo(
    BuildContext context,
    ContactController controller,
  ) {
    return FadeInWidget(
      slideOffset: const Offset(-30, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Let\'s work together!',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Feel free to reach out if you want to collaborate, '
            'have a question, or just want to connect.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 32),
          _ContactInfoTile(
            icon: Icons.email_outlined,
            title: 'Email',
            value: AppConstants.email,
            onTap: () => controller.openUrl(
              'mailto:${AppConstants.email}',
            ),
          ),
          const SizedBox(height: 16),
          _ContactInfoTile(
            icon: FontAwesomeIcons.github,
            title: 'GitHub',
            value: 'github.com/yourusername',
            onTap: () => controller.openUrl(AppConstants.githubUrl),
          ),
          const SizedBox(height: 16),
          _ContactInfoTile(
            icon: FontAwesomeIcons.linkedin,
            title: 'LinkedIn',
            value: 'linkedin.com/in/yourusername',
            onTap: () => controller.openUrl(AppConstants.linkedinUrl),
          ),
        ],
      ),
    );
  }

  Widget _buildContactForm(
    BuildContext context,
    ContactController controller,
  ) {
    return FadeInWidget(
      slideOffset: const Offset(30, 0),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.dividerColor),
        ),
        child: Column(
          children: [
            _buildTextField(
              controller: controller.nameController,
              hint: 'Your Name',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: controller.emailController,
              hint: 'Your Email',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: controller.messageController,
              hint: 'Your Message',
              icon: Icons.message_outlined,
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: Obx(() => GradientButton(
                    text: controller.isSending.value
                        ? 'Sending...'
                        : 'Send Message',
                    icon: Icons.send,
                    onPressed: controller.sendEmail,
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(color: AppTheme.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: AppTheme.textSecondary.withOpacity(0.6),
        ),
        prefixIcon: maxLines == 1
            ? Icon(icon, color: AppTheme.primaryColor, size: 20)
            : null,
        filled: true,
        fillColor: AppTheme.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.dividerColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.dividerColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppTheme.primaryColor,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}

class _ContactInfoTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  const _ContactInfoTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  State<_ContactInfoTile> createState() => _ContactInfoTileState();
}

class _ContactInfoTileState extends State<_ContactInfoTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _isHovered ? AppTheme.surfaceColor : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered
                  ? AppTheme.primaryColor.withOpacity(0.3)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  widget.icon,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.value,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
