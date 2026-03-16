import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_portfolio/core/theme/app_theme.dart';
import 'package:flutter_portfolio/core/constants/app_constants.dart';
import 'package:flutter_portfolio/core/utils/responsive_helper.dart';
import 'package:flutter_portfolio/shared/widgets/section_title.dart';
import 'package:flutter_portfolio/shared/widgets/fade_in_widget.dart';
import 'package:flutter_portfolio/features/projects/models/project_model.dart';
import 'package:flutter_portfolio/features/projects/controllers/projects_controller.dart';
import 'package:flutter_portfolio/features/home/controllers/home_controller.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    final projectsController = Get.put(ProjectsController());

    return Container(
      key: homeController.sectionKeys[AppConstants.projectsSection],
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
                  title: 'My Projects',
                  subtitle: 'Recent work',
                ),
              ),
              Obx(() => _buildProjectsGrid(
                    context,
                    projectsController.projects,
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectsGrid(
    BuildContext context,
    List<ProjectModel> projects,
  ) {
    final crossAxisCount = ResponsiveHelper.projectGridCount(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 1.1,
      ),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        return FadeInWidget(
          delay: Duration(milliseconds: index * 120),
          child: _ProjectCard(project: projects[index]),
        );
      },
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final ProjectModel project;

  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()
          ..translate(0.0, _isHovered ? -8.0 : 0.0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? AppTheme.primaryColor.withOpacity(0.5)
                : AppTheme.dividerColor,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color:
                        AppTheme.primaryColor.withOpacity(0.15),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 16),
            _buildTitle(context),
            const SizedBox(height: 8),
            Expanded(child: _buildDescription(context)),
            const SizedBox(height: 16),
            _buildTechnologies(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(
          Icons.folder_open,
          color: AppTheme.primaryColor,
          size: 32,
        ),
        Row(
          children: [
            if (widget.project.githubUrl != null)
              _LinkIcon(
                icon: FontAwesomeIcons.github,
                url: widget.project.githubUrl!,
              ),
            if (widget.project.liveUrl != null) ...[
              const SizedBox(width: 12),
              _LinkIcon(
                icon: FontAwesomeIcons.arrowUpRightFromSquare,
                url: widget.project.liveUrl!,
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      widget.project.title,
      style: Theme.of(context).textTheme.titleLarge,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Text(
      widget.project.description,
      style: Theme.of(context).textTheme.bodyMedium,
      maxLines: 4,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildTechnologies() {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: widget.project.technologies
          .map((tech) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color:
                      AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tech,
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _LinkIcon extends StatelessWidget {
  final IconData icon;
  final String url;

  const _LinkIcon({required this.icon, required this.url});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openUrl(url),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(
          icon,
          color: AppTheme.textSecondary,
          size: 18,
        ),
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
