import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod_template/portfolio/constants/portfolio_colors.dart';
import 'package:flutter_riverpod_template/portfolio/constants/portfolio_data.dart';
import 'package:flutter_riverpod_template/portfolio/models/portfolio_models.dart';
import 'package:flutter_riverpod_template/portfolio/widgets/common_widgets.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  void _showProjectDetails(BuildContext context, ProjectItem project) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      builder: (ctx) => ProjectDetailsDialog(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final isTablet = screenWidth >= 680 && screenWidth < 1024;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 60 : 20,
        vertical: 70,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1250),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SectionHeader(
                  tag: "// 04. Featured Projects",
                  title: "Published Applications & Enterprise Systems",
                  subtitle:
                      "Production-grade mobile ecosystems and real-time streaming applications. Tap on any card for full architecture overview, key features, and engineering responsibilities.",
                ),
              ),

              // ==========================================
              // GROUP 1: PUBLISHED PRODUCTION APPLICATIONS
              // ==========================================
              _buildCategoryHeader(
                icon: Icons.verified_rounded,
                title: "Published Applications",
                badge: "Live on Stores",
                badgeColor: const Color(0xFF10B981),
              ),
              const SizedBox(height: 18),
              _buildProjectRowOrGrid(
                context: context,
                projects: PortfolioData.publishedProjects,
                isDesktop: isDesktop,
                isTablet: isTablet,
                screenWidth: screenWidth,
              ),

              const SizedBox(height: 56),

              // ==========================================
              // GROUP 2: ENTERPRISE, STREAMING & PLUGINS
              // ==========================================
              _buildCategoryHeader(
                icon: Icons.rocket_launch_rounded,
                title: "Enterprise Systems & In-Development Projects",
                badge: "Showcase & Architecture",
                badgeColor: const Color(0xFF00D2FF),
              ),
              const SizedBox(height: 18),
              _buildProjectRowOrGrid(
                context: context,
                projects: PortfolioData.otherProjects,
                isDesktop: isDesktop,
                isTablet: isTablet,
                screenWidth: screenWidth,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryHeader({
    required IconData icon,
    required String title,
    required String badge,
    required Color badgeColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: badgeColor),
        const SizedBox(width: 10),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: PortfolioColors.textPrimary,
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: badgeColor.withValues(alpha: 0.35),
            ),
          ),
          child: Text(
            badge,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: badgeColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectRowOrGrid({
    required BuildContext context,
    required List<ProjectItem> projects,
    required bool isDesktop,
    required bool isTablet,
    required double screenWidth,
  }) {
    if (isDesktop) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = (constraints.maxWidth - 40) / 3;
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            children: projects.map((project) {
              return SizedBox(
                width: cardWidth,
                child: _ProjectCard(
                  project: project,
                  onCardTap: () => _showProjectDetails(context, project),
                ),
              );
            }).toList(),
          );
        },
      );
    } else if (isTablet) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = (constraints.maxWidth - 20) / 2;
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            children: projects.map((project) {
              return SizedBox(
                width: cardWidth,
                child: _ProjectCard(
                  project: project,
                  onCardTap: () => _showProjectDetails(context, project),
                ),
              );
            }).toList(),
          );
        },
      );
    } else {
      return Column(
        children: projects.map((project) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _ProjectCard(
              project: project,
              onCardTap: () => _showProjectDetails(context, project),
            ),
          );
        }).toList(),
      );
    }
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectItem project;
  final VoidCallback onCardTap;

  const _ProjectCard({
    required this.project,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      borderRadius: 20,
      borderColor: project.badgeColor.withValues(alpha: 0.35),
      glowColor: project.badgeColor,
      onTap: onCardTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Platform badge + Direct Store Button(s)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Platform tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                decoration: BoxDecoration(
                  color: project.badgeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: project.badgeColor.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(project.platformIcon,
                        size: 13, color: project.badgeColor),
                    const SizedBox(width: 6),
                    Text(
                      project.platform,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: project.badgeColor,
                      ),
                    ),
                  ],
                ),
              ),

              // Store Button(s) (Supports single or multiple store buttons e.g. App Store + Google Play)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (project.storeUrl != null)
                    _buildDirectStoreButton(
                      url: project.storeUrl!,
                      text: project.storeButtonText ?? "Store",
                      icon: project.platformIcon,
                      color: project.badgeColor,
                    ),
                  if (project.secondaryStoreUrl != null) ...[
                    const SizedBox(height: 6),
                    _buildDirectStoreButton(
                      url: project.secondaryStoreUrl!,
                      text: project.secondaryStoreButtonText ?? "Google Play",
                      icon: project.secondaryPlatformIcon ?? Icons.android_rounded,
                      color: const Color(0xFF10B981),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Title & Subtitle
          Text(
            project.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: PortfolioColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            project.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: project.badgeColor,
            ),
          ),
          const SizedBox(height: 12),

          // Short Description
          Text(
            project.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 12.5,
              color: PortfolioColors.textSecondary,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: PortfolioColors.border),
          const SizedBox(height: 12),

          // Tech Stack chips (first 4)
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ...project.techStack.take(4).map((tech) {
                return TechChip(
                  label: tech,
                  color: project.badgeColor,
                  isSmall: true,
                );
              }),
              if (project.techStack.length > 4)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: PortfolioColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    "+${project.techStack.length - 4}",
                    style: GoogleFonts.poppins(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: PortfolioColors.textMuted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // View Details Action Link
          Row(
            children: [
              Text(
                "Tap for full details",
                style: GoogleFonts.poppins(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: project.badgeColor,
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.arrow_forward_rounded,
                size: 13,
                color: project.badgeColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDirectStoreButton({
    required String url,
    required String text,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () => UrlHelper.launchWebUrl(url),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: color,
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 5),
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectDetailsDialog extends StatelessWidget {
  final ProjectItem project;

  const ProjectDetailsDialog({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final dialogWidth = screenWidth > 820 ? 780.0 : screenWidth * 0.92;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            width: dialogWidth,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.88,
            ),
            decoration: BoxDecoration(
              color: PortfolioColors.backgroundSecondary.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: project.badgeColor.withValues(alpha: 0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: project.badgeColor.withValues(alpha: 0.25),
                  blurRadius: 36,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Modal Header
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                  decoration: BoxDecoration(
                    color: PortfolioColors.surface,
                    border: const Border(
                      bottom: BorderSide(color: PortfolioColors.border, width: 1),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color:
                                    project.badgeColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                project.platformIcon,
                                color: project.badgeColor,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    project.title,
                                    style: GoogleFonts.poppins(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: PortfolioColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    project.subtitle,
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: project.badgeColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.close_rounded,
                          color: PortfolioColors.textSecondary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // Modal Scrollable Content
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Overview
                        Text(
                          "Overview",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: PortfolioColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          project.description,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: PortfolioColors.textSecondary,
                            height: 1.65,
                          ),
                        ),

                        // Application Screenshots (If available)
                        if (project.screenshots.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          const Divider(color: PortfolioColors.border),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Icon(
                                Icons.photo_library_outlined,
                                size: 18,
                                color: project.badgeColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Application Screenshots & UI Preview",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: PortfolioColors.textPrimary,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "Tap screenshot to view",
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  color: PortfolioColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            height: 290,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: project.screenshots.length,
                              separatorBuilder: (context, index) => const SizedBox(width: 14),
                              itemBuilder: (context, index) {
                                final imgPath = project.screenshots[index];
                                return GestureDetector(
                                  onTap: () => _showFullscreenImage(
                                    context,
                                    imgPath,
                                    project.title,
                                  ),
                                  child: Container(
                                    width: 145,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: project.badgeColor.withValues(alpha: 0.35),
                                        width: 1.2,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.45),
                                          blurRadius: 14,
                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Image.asset(
                                            imgPath,
                                            fit: BoxFit.cover,
                                            errorBuilder: (ctx, err, _) => Container(
                                              color: PortfolioColors.surfaceElevated,
                                              child: const Center(
                                                child: Icon(
                                                  Icons.broken_image_rounded,
                                                  color: PortfolioColors.textMuted,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 8,
                                            right: 8,
                                            child: Container(
                                              padding: const EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withValues(alpha: 0.7),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.fullscreen_rounded,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),
                        const Divider(color: PortfolioColors.border),
                        const SizedBox(height: 20),

                        // Key Features
                        Text(
                          "Key Features",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: PortfolioColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...project.keyFeatures.map((feature) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 5),
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: project.badgeColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    feature,
                                    style: GoogleFonts.poppins(
                                      fontSize: 13.5,
                                      color: PortfolioColors.textSecondary,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),

                        // My Responsibilities
                        if (project.responsibilities.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          const Divider(color: PortfolioColors.border),
                          const SizedBox(height: 20),
                          Text(
                            "My Responsibilities & Engineering Role",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: PortfolioColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...project.responsibilities.map((resp) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.check_circle_outline_rounded,
                                    size: 16,
                                    color: project.badgeColor,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      resp,
                                      style: GoogleFonts.poppins(
                                        fontSize: 13.5,
                                        color: PortfolioColors.textSecondary,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],

                        const SizedBox(height: 20),
                        const Divider(color: PortfolioColors.border),
                        const SizedBox(height: 20),

                        // Tech Stack
                        Text(
                          "Tech Stack & Architecture",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: PortfolioColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: project.techStack.map((tech) {
                            return TechChip(
                              label: tech,
                              color: project.badgeColor,
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                // Modal Footer
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                  decoration: BoxDecoration(
                    color: PortfolioColors.surface,
                    border: const Border(
                      top: BorderSide(color: PortfolioColors.border, width: 1),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (project.storeUrl != null)
                              GlowButton(
                                text:
                                    "Open on ${project.storeButtonText ?? 'Store'}",
                                icon: project.platformIcon,
                                accentColor: project.badgeColor,
                                onPressed: () =>
                                    UrlHelper.launchWebUrl(project.storeUrl!),
                              ),
                            if (project.secondaryStoreUrl != null)
                              GlowButton(
                                text:
                                    "Open on ${project.secondaryStoreButtonText ?? 'Google Play'}",
                                icon: project.secondaryPlatformIcon ??
                                    Icons.android_rounded,
                                accentColor: const Color(0xFF10B981),
                                onPressed: () => UrlHelper.launchWebUrl(
                                    project.secondaryStoreUrl!),
                              ),
                            if (project.storeUrl == null &&
                                project.secondaryStoreUrl == null)
                              Text(
                                "Status: In Production / Architecture Showcase",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                  color: PortfolioColors.textMuted,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      GlowButton(
                        text: "Close",
                        isOutlined: true,
                        accentColor: PortfolioColors.textSecondary,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showFullscreenImage(
      BuildContext context, String imagePath, String title) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                constraints:
                    const BoxConstraints(maxWidth: 420, maxHeight: 780),
                decoration: BoxDecoration(
                  color: PortfolioColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: PortfolioColors.border,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.65),
                      blurRadius: 40,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(19),
                  child: InteractiveViewer(
                    maxScale: 3.5,
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.7),
                  ),
                  icon: const Icon(Icons.close_rounded,
                      color: Colors.white, size: 22),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
