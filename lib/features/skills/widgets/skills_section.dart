import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';
import 'package:flutter_portfolio/core/utils/responsive_helper.dart';
import 'package:flutter_portfolio/shared/widgets/section_title.dart';
import 'package:flutter_portfolio/shared/widgets/fade_in_widget.dart';
import 'package:flutter_portfolio/features/skills/models/skill_model.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class SkillsSection extends GetView<HomeController> {
  const SkillsSection({super.key});

  static const List<SkillModel> _skills = [
    SkillModel(
      name: 'Flutter',
      icon: FontAwesomeIcons.mobile,
      proficiency: 0.9,
      color: Color(0xFF02569B),
    ),
    SkillModel(
      name: 'Dart',
      icon: FontAwesomeIcons.code,
      proficiency: 0.88,
      color: Color(0xFF0175C2),
    ),
    SkillModel(
      name: 'Firebase',
      icon: FontAwesomeIcons.fire,
      proficiency: 0.8,
      color: Color(0xFFFFA000),
    ),
    SkillModel(
      name: 'REST APIs',
      icon: FontAwesomeIcons.server,
      proficiency: 0.85,
      color: Color(0xFF4CAF50),
    ),
    SkillModel(
      name: 'Git',
      icon: FontAwesomeIcons.codeBranch,
      proficiency: 0.82,
      color: Color(0xFFF05032),
    ),
    SkillModel(
      name: 'UI/UX Design',
      icon: FontAwesomeIcons.paintbrush,
      proficiency: 0.75,
      color: Color(0xFFE91E63),
    ),
    SkillModel(
      name: 'State Mgmt',
      icon: FontAwesomeIcons.layerGroup,
      proficiency: 0.87,
      color: Color(0xFF9C27B0),
    ),
    SkillModel(
      name: 'Testing',
      icon: FontAwesomeIcons.vial,
      proficiency: 0.7,
      color: Color(0xFF00BCD4),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      key: controller.sectionKeys[AppConstants.skillsSection],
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
                  title: 'My Skills',
                  subtitle: 'What I work with',
                ),
              ),
              _buildSkillsGrid(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillsGrid(BuildContext context) {
    final crossAxisCount = ResponsiveHelper.skillGridCount(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.3,
      ),
      itemCount: _skills.length,
      itemBuilder: (context, index) {
        return FadeInWidget(
          delay: Duration(milliseconds: index * 100),
          child: _SkillCard(skill: _skills[index]),
        );
      },
    );
  }
}

class _SkillCard extends StatefulWidget {
  final SkillModel skill;

  const _SkillCard({required this.skill});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()
          ..scale(_isHovered ? 1.05 : 1.0),
        transformAlignment: Alignment.center,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isHovered
              ? AppTheme.cardColor
              : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? widget.skill.color.withOpacity(0.5)
                : AppTheme.dividerColor,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: widget.skill.color.withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.skill.icon,
              size: 32,
              color: widget.skill.color,
            ),
            const SizedBox(height: 12),
            Text(
              widget.skill.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            _buildProgressBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: widget.skill.proficiency,
            backgroundColor: AppTheme.dividerColor,
            valueColor:
                AlwaysStoppedAnimation<Color>(widget.skill.color),
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${(widget.skill.proficiency * 100).toInt()}%',
          style: TextStyle(
            color: widget.skill.color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
