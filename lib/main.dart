import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PortfolioApp());
}

// =============================================================================
// APP COLORS & THEME
// =============================================================================

class AppColors {
  // Background colors
  static const Color bgPrimary = Color(0xFF0F172A);
  static const Color bgSecondary = Color(0xFF1E293B);
  static const Color bgCard = Color(0xFF1E293B);
  static const Color bgCardHover = Color(0xFF334155);
  static const Color border = Color(0xFF334155);

  // Accent colors (Teal/Cyan)
  static const Color accent = Color(0xFF06B6D4);
  static const Color accentLight = Color(0xFF22D3EE);
  static const Color accentLightest = Color(0xFF67E8F9);

  // Secondary accent (Purple)
  static const Color accentPurple = Color(0xFF8B5CF6);
  static const Color accentPink = Color(0xFFEC4899);

  // Text colors
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF64748B);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [accent, accentPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0F172A), Color(0xFF1E293B), Color(0xFF0F172A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// =============================================================================
// MAIN APP
// =============================================================================

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ravi Ranjan — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bgPrimary,
        primaryColor: AppColors.accent,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).apply(
          bodyColor: AppColors.textPrimary,
          displayColor: AppColors.textPrimary,
        ),
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.accentPurple,
          surface: AppColors.bgSecondary,
        ),
      ),
      home: const PortfolioHome(),
    );
  }
}

// =============================================================================
// PORTFOLIO HOME
// =============================================================================

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _resumeKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const HeroSection(),
                ProjectsSection(key: _projectsKey),
                ResumeSection(key: _resumeKey),
                ContactSection(key: _contactKey),
                const FooterSection(),
              ],
            ),
          ),
          // Floating Navigation
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: NavBar(
              onProjectsTap: () => _scrollToSection(_projectsKey),
              onResumeTap: () => _scrollToSection(_resumeKey),
              onContactTap: () => _scrollToSection(_contactKey),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// NAVIGATION BAR
// =============================================================================

class NavBar extends StatelessWidget {
  final VoidCallback onProjectsTap;
  final VoidCallback onResumeTap;
  final VoidCallback onContactTap;

  const NavBar({
    super.key,
    required this.onProjectsTap,
    required this.onResumeTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 768;

    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.bgSecondary.withOpacity(0.9),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppColors.border.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo
            ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.primaryGradient.createShader(bounds),
              child: Text(
                'RR',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            if (isDesktop) ...[
              const SizedBox(width: 40),
              _NavItem(label: 'Projects', onTap: onProjectsTap),
              const SizedBox(width: 24),
              _NavItem(label: 'Resume', onTap: onResumeTap),
              const SizedBox(width: 24),
              _NavItem(label: 'Contact', onTap: onContactTap),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavItem({required this.label, required this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _isHovered ? AppColors.accent : AppColors.textSecondary,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

// =============================================================================
// HERO SECTION
// =============================================================================

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 100 : (isTablet ? 60 : 24),
        vertical: isDesktop ? 160 : 120,
      ),
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),
          // Greeting
          Text(
            '👋 Hi, I\'m',
            style: GoogleFonts.inter(
              fontSize: isDesktop ? 24 : 18,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          // Name with gradient
          ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.primaryGradient.createShader(bounds),
            child: Text(
              'Ravi Ranjan',
              style: GoogleFonts.poppins(
                fontSize: isDesktop ? 72 : (isTablet ? 56 : 42),
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Role
          Text(
            'Flutter Developer • Mobile Apps • UI/UX',
            style: GoogleFonts.inter(
              fontSize: isDesktop ? 24 : (isTablet ? 20 : 16),
              color: AppColors.accent,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          // Description
          SizedBox(
            width: isDesktop ? 700 : double.infinity,
            child: Text(
              'Creative and driven Flutter Developer with 4+ years of experience in designing, '
              'developing, and maintaining mobile applications in PropTech, Gaming, and FinTech industries. '
              'Building beautiful, performant mobile experiences with clean architecture.',
              style: GoogleFonts.inter(
                fontSize: isDesktop ? 18 : 16,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 40),
          // CTA Buttons
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _GradientButton(
                label: 'Hire Me',
                icon: Icons.work_outline,
                onTap: () => _launchURL('mailto:ranjan.ranjan19750@gmail.com'),
              ),
              _OutlineButton(
                label: 'Download Resume',
                icon: Icons.download_outlined,
                onTap: () => _downloadResume(context),
              ),
            ],
          ),
          const SizedBox(height: 48),
          // Social Links
          const SocialLinks(),
        ],
      ),
    );
  }
}

// =============================================================================
// SOCIAL LINKS
// =============================================================================

class SocialLinks extends StatelessWidget {
  const SocialLinks({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SocialIcon(
          icon: FontAwesomeIcons.github,
          url: 'https://github.com/raviranjan19750',
          tooltip: 'GitHub',
        ),
        const SizedBox(width: 16),
        _SocialIcon(
          icon: FontAwesomeIcons.linkedin,
          url: 'https://linkedin.com/in/raviranjan19750',
          // Update with your LinkedIn
          tooltip: 'LinkedIn',
        ),
        const SizedBox(width: 16),
        _SocialIcon(
          icon: Icons.email_outlined,
          url: 'mailto:ranjan.ranjan19750@gmail.com',
          tooltip: 'Email',
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final String url;
  final String tooltip;

  const _SocialIcon({
    required this.icon,
    required this.url,
    required this.tooltip,
  });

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
      child: Tooltip(
        message: widget.tooltip,
        child: GestureDetector(
          onTap: () => _launchURL(widget.url),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _isHovered
                  ? AppColors.accent.withOpacity(0.2)
                  : AppColors.bgSecondary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isHovered ? AppColors.accent : AppColors.border,
              ),
            ),
            child: Icon(
              widget.icon,
              color: _isHovered ? AppColors.accent : AppColors.textSecondary,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// BUTTONS
// =============================================================================

class _GradientButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _GradientButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlineButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _OutlineButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<_OutlineButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            color: _isHovered
                ? AppColors.accent.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? AppColors.accent : AppColors.border,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                color: _isHovered ? AppColors.accent : AppColors.textSecondary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _isHovered
                      ? AppColors.accent
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// PROJECTS SECTION
// =============================================================================

class Project {
  final String name;
  final String description;
  final List<String> tech;
  final String demoUrl;
  final String repoUrl;
  final String? imagePath;
  final Color accentColor;
  final IconData icon;
  final bool isFeatured;

  const Project({
    required this.name,
    required this.description,
    required this.tech,
    required this.demoUrl,
    required this.repoUrl,
    this.imagePath,
    this.accentColor = AppColors.accent,
    this.icon = Icons.code_rounded,
    this.isFeatured = false,
  });
}

// Featured Project (E-Commerce Web)
const Project featuredProject = Project(
  name: 'E-Commerce Web App',
  description:
      'Full-stack E-Commerce platform built with Flutter Web featuring product catalog, shopping cart, user authentication, Razorpay payment gateway integration, order management, and admin dashboard. Responsive design optimized for all devices.',
  tech: ['Flutter Web', 'Riverpod', 'Firebase Auth', 'Razorpay', 'Firestore', 'REST API'],
  demoUrl: 'https://github.com/raviranjan19750/E-commerce-web-app',
  repoUrl: 'https://github.com/raviranjan19750/E-commerce-web-app',
  accentColor: Color(0xFF10B981),
  icon: Icons.shopping_cart_outlined,
  isFeatured: true,
);

// Other Projects
final List<Project> projects = [
  Project(
    name: 'Pet Adoption App',
    description:
        'Find your next best friend! Flutter app with dark theme, beautiful Hero animations, Cubit state management, and DDD architecture.',
    tech: ['Flutter', 'Cubit', 'DDD', 'Hero Animations'],
    demoUrl: 'https://github.com/raviranjan19750/petAdoption',
    repoUrl: 'https://github.com/raviranjan19750/petAdoption',
    accentColor: const Color(0xFF6366F1),
    icon: Icons.pets_outlined,
  ),
  Project(
    name: 'Movie Database',
    description:
        'Native Android app with RxJava debounce search, MVVM architecture, Room offline database, and smooth UI transitions.',
    tech: ['Kotlin', 'RxJava', 'MVVM', 'Room'],
    demoUrl: 'https://github.com/raviranjan19750/TmDB-Inshorts',
    repoUrl: 'https://github.com/raviranjan19750/TmDB-Inshorts',
    accentColor: const Color(0xFF01B4E4),
    icon: Icons.movie_outlined,
  ),
  Project(
    name: 'Pokemon Explorer',
    description:
        'Browse and explore Pokemon with paginated API calls, Cubit state management, and clean MVVM architecture.',
    tech: ['Flutter', 'Cubit', 'API', 'Pagination'],
    demoUrl: 'https://github.com/raviranjan19750/showwcase_pokemon',
    repoUrl: 'https://github.com/raviranjan19750/showwcase_pokemon',
    accentColor: const Color(0xFFFFCB05),
    icon: Icons.catching_pokemon_outlined,
  ),
  Project(
    name: 'Sales Metric Tracker',
    description:
        'Track sales metrics with custom forms, validators, Firebase authentication, and real-time data sync.',
    tech: ['Flutter', 'Riverpod', 'Firebase', 'Forms'],
    demoUrl: 'https://github.com/raviranjan19750/eazyPGSalesReadme',
    repoUrl: 'https://github.com/raviranjan19750/eazyPGSalesReadme',
    accentColor: const Color(0xFF8B5CF6),
    icon: Icons.analytics_outlined,
  ),
  Project(
    name: 'Food Delivery',
    description:
        'React Native app with live rider tracking, Redux state management, and real-time order updates.',
    tech: ['React Native', 'Redux', 'Maps', 'Real-time'],
    demoUrl: 'https://github.com/raviranjan19750/AwesomeProject',
    repoUrl: 'https://github.com/raviranjan19750/AwesomeProject',
    accentColor: const Color(0xFFF97316),
    icon: Icons.delivery_dining_rounded,
  ),
  Project(
    name: 'Covid Nearby Stores',
    description:
        'Find nearby essential stores using Geo Location API. Filter ATMs, cafes, hospitals with distance-based sorting.',
    tech: ['Android', 'Geo API', 'MVC', 'RecyclerView'],
    demoUrl: 'https://github.com/raviranjan19750/Covid-nearby-store',
    repoUrl: 'https://github.com/raviranjan19750/Covid-nearby-store',
    accentColor: const Color(0xFFEF4444),
    icon: Icons.location_on_outlined,
  ),
];

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600;

    int crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);
    double horizontalPadding = isDesktop ? 100 : (isTablet ? 60 : 24);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 80,
      ),
      color: AppColors.bgPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          _SectionTitle(title: 'Featured Projects', subtitle: 'My Work'),
          const SizedBox(height: 48),
          // Featured Project Card (E-Commerce)
          FeaturedProjectCard(project: featuredProject),
          const SizedBox(height: 48),
          // Other Projects Label
          Text(
            'Other Projects',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          // Projects Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: isDesktop ? 0.95 : (isTablet ? 0.9 : 0.85),
            ),
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return ProjectCard(project: projects[index]);
            },
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// FEATURED PROJECT CARD (E-Commerce Highlight)
// =============================================================================

class FeaturedProjectCard extends StatefulWidget {
  final Project project;

  const FeaturedProjectCard({super.key, required this.project});

  @override
  State<FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<FeaturedProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: _isHovered
            ? (Matrix4.identity()..scale(1.01))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              widget.project.accentColor.withOpacity(0.15),
              AppColors.bgCard,
              AppColors.bgCard,
            ],
          ),
          border: Border.all(
            color: _isHovered
                ? widget.project.accentColor
                : widget.project.accentColor.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: widget.project.accentColor.withOpacity(0.3),
                    blurRadius: 40,
                    offset: const Offset(0, 15),
                  ),
                ]
              : [
                  BoxShadow(
                    color: widget.project.accentColor.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
        ),
        child: isDesktop || isTablet
            ? _buildHorizontalLayout(isDesktop)
            : _buildVerticalLayout(),
      ),
    );
  }

  Widget _buildHorizontalLayout(bool isDesktop) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left: Image/Visual
        Expanded(
          flex: isDesktop ? 2 : 1,
          child: _buildProjectVisual(height: 280),
        ),
        // Right: Content
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: _buildContent(),
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProjectVisual(height: 200),
        Padding(
          padding: const EdgeInsets.all(24),
          child: _buildContent(),
        ),
      ],
    );
  }

  Widget _buildProjectVisual({required double height}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(18),
          bottomLeft: Radius.circular(18),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            widget.project.accentColor.withOpacity(0.2),
            widget.project.accentColor.withOpacity(0.05),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background decorations
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.project.accentColor.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            left: -30,
            bottom: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.project.accentColor.withOpacity(0.08),
              ),
            ),
          ),
          // Featured badge
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.project.accentColor,
                    widget.project.accentColor.withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: widget.project.accentColor.withOpacity(0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star_rounded, color: Colors.white, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'FEATURED',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Main icon
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _isHovered
                    ? widget.project.accentColor.withOpacity(0.25)
                    : widget.project.accentColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: widget.project.accentColor.withOpacity(0.4),
                  width: 2,
                ),
              ),
              child: Icon(
                widget.project.icon,
                size: 56,
                color: widget.project.accentColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Project Name
        Text(
          widget.project.name,
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        // Description
        Text(
          widget.project.description,
          style: GoogleFonts.inter(
            fontSize: 15,
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        // Tech Stack
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.project.tech
              .map(
                (tech) => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: widget.project.accentColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: widget.project.accentColor.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    tech,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: widget.project.accentColor,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 24),
        // Action Buttons
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _FeaturedButton(
              label: 'View Live Demo',
              icon: Icons.rocket_launch_rounded,
              isPrimary: true,
              color: widget.project.accentColor,
              onTap: () => _launchURL(widget.project.demoUrl),
            ),
            _FeaturedButton(
              label: 'View Source Code',
              icon: FontAwesomeIcons.github,
              isPrimary: false,
              color: widget.project.accentColor,
              onTap: () => _launchURL(widget.project.repoUrl),
            ),
          ],
        ),
      ],
    );
  }
}

class _FeaturedButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isPrimary;
  final Color color;
  final VoidCallback onTap;

  const _FeaturedButton({
    required this.label,
    required this.icon,
    required this.isPrimary,
    required this.color,
    required this.onTap,
  });

  @override
  State<_FeaturedButton> createState() => _FeaturedButtonState();
}

class _FeaturedButtonState extends State<_FeaturedButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: widget.isPrimary
                ? (_isHovered
                    ? widget.color
                    : widget.color.withOpacity(0.9))
                : (_isHovered
                    ? widget.color.withOpacity(0.15)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.isPrimary
                  ? widget.color
                  : (_isHovered ? widget.color : AppColors.border),
              width: widget.isPrimary ? 0 : 1.5,
            ),
            boxShadow: widget.isPrimary && _isHovered
                ? [
                    BoxShadow(
                      color: widget.color.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 18,
                color: widget.isPrimary
                    ? Colors.white
                    : (_isHovered ? widget.color : AppColors.textSecondary),
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: widget.isPrimary
                      ? Colors.white
                      : (_isHovered ? widget.color : AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// PROJECT CARD
// =============================================================================

class ProjectCard extends StatefulWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: _isHovered
            ? (Matrix4.identity()..scale(1.02))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? widget.project.accentColor.withOpacity(0.5)
                : AppColors.border,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: widget.project.accentColor.withOpacity(0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project Image Placeholder
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    widget.project.accentColor.withOpacity(0.2),
                    widget.project.accentColor.withOpacity(0.05),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  // Background pattern
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.project.accentColor.withOpacity(0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    left: -30,
                    bottom: -30,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.project.accentColor.withOpacity(0.08),
                      ),
                    ),
                  ),
                  // Main icon
                  Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _isHovered
                            ? widget.project.accentColor.withOpacity(0.2)
                            : widget.project.accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: widget.project.accentColor.withOpacity(0.3),
                        ),
                      ),
                      child: Icon(
                        widget.project.icon,
                        size: 40,
                        color: widget.project.accentColor,
                      ),
                    ),
                  ),
                  // Hover gradient overlay
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _isHovered ? 1.0 : 0.0,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            widget.project.accentColor.withOpacity(0.2),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Project Name
                    Text(
                      widget.project.name,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    // Description
                    Expanded(
                      child: Text(
                        widget.project.description,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Tech Stack
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: widget.project.tech
                          .take(4)
                          .map(
                            (tech) => _TechChip(
                              label: tech,
                              color: widget.project.accentColor,
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    // Action Buttons
                    Row(
                      children: [
                        _SmallButton(
                          label: 'Demo',
                          icon: Icons.play_arrow_rounded,
                          onTap: () => _launchURL(widget.project.demoUrl),
                        ),
                        const SizedBox(width: 10),
                        _SmallButton(
                          label: 'GitHub',
                          icon: FontAwesomeIcons.github,
                          onTap: () => _launchURL(widget.project.repoUrl),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TechChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}

class _SmallButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SmallButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SmallButton> createState() => _SmallButtonState();
}

class _SmallButtonState extends State<_SmallButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _isHovered
                ? AppColors.accent.withOpacity(0.2)
                : AppColors.bgSecondary,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _isHovered ? AppColors.accent : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 14,
                color: _isHovered ? AppColors.accent : AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _isHovered ? AppColors.accent : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// RESUME SECTION
// =============================================================================

class ResumeSection extends StatelessWidget {
  const ResumeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600;
    double horizontalPadding = isDesktop ? 100 : (isTablet ? 60 : 24);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 80,
      ),
      color: AppColors.bgSecondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(title: 'Resume', subtitle: 'Experience & Education'),
          const SizedBox(height: 48),
          // Experience and Education
          if (isDesktop)
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _ExperienceColumn()),
                SizedBox(width: 60),
                Expanded(child: _EducationColumn()),
              ],
            )
          else
            const Column(
              children: [
                _ExperienceColumn(),
                SizedBox(height: 48),
                _EducationColumn(),
              ],
            ),
          const SizedBox(height: 60),
          // Skills
          _SkillsSection(),
          const SizedBox(height: 48),
          // Download Resume Button
          Center(
            child: _GradientButton(
              label: 'Download Full Resume',
              icon: Icons.download_rounded,
              onTap: () => _downloadResume(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceColumn extends StatelessWidget {
  const _ExperienceColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.work_outline, color: AppColors.accent, size: 24),
            const SizedBox(width: 12),
            Text(
              'Experience',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const _TimelineItem(
          title: 'Software Engineer II',
          subtitle: 'Briskpe',
          period: 'Sep 2024 - Present',
          description:
              '• Developing white label solution for cross border payments using Flutter Web & Mobile\n• Built operations portal to verify compliance and risk profiles adhering to RBI policies',
          isFirst: true,
        ),
        const _TimelineItem(
          title: 'Software Engineer II',
          subtitle: 'Pepper Money India',
          period: 'May 2023 - Jul 2024',
          description:
              '• Developed FinTech Prepaid card app using clean architecture with Azure CI/CD\n• Reduced app size to <50 MB, improved stability by 42%\n• Integrated RESTful APIs and third-party services',
        ),
        const _TimelineItem(
          title: 'Mobile Engineer',
          subtitle: '4B Network Pvt. Ltd',
          period: 'Aug 2022 - May 2023',
          description:
              '• Developed 2 apps in Flutter and native Android with MVVM\n• Implemented DDD architecture with Flutter BLoC',
        ),
        const _TimelineItem(
          title: 'App Developer',
          subtitle: 'Collegedunia Web Pvt Ltd',
          period: 'May 2021 - Aug 2022',
          description:
              '• Developed Android apps in Kotlin using MVVM\n• Integrated Google Safety APIs for secure network calls',
        ),
        const _TimelineItem(
          title: 'App Developer Intern',
          subtitle: 'Eazyapp Tech Private Ltd',
          period: 'Oct 2018 - Jul 2020',
          description:
              '• Built 3 Tenant/Management apps\n• Firebase/Firestore database, Retrofit, Room',
          isLast: true,
        ),
      ],
    );
  }
}

class _EducationColumn extends StatelessWidget {
  const _EducationColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.school_outlined,
              color: AppColors.accentPurple,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              'Education',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const _TimelineItem(
          title: 'B.Tech in Computer Science',
          subtitle: 'Delhi Technological University (DCE)',
          period: 'May 2017 - May 2021',
          description:
              '• GPA: 8.0/10\n• Focused on Software Engineering & Mobile Development',
          isFirst: true,
          isLast: false,
          accentColor: AppColors.accentPurple,
        ),
        const SizedBox(height: 24),
        // Achievements Section
        Row(
          children: [
            Icon(
              Icons.emoji_events_outlined,
              color: Color(0xFFFFD700),
              size: 24,
            ),
            SizedBox(width: 12),
            Text(
              'Achievements',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const _TimelineItem(
          title: 'National Robotic Competition',
          subtitle: 'Runner Up',
          period: '2017',
          description:
              '• Engineered remote controlled crane able to lift 3-5 KG\n• Equipped with IR sensors and Arduino board',
          isFirst: true,
          accentColor: Color(0xFFFFD700),
        ),
        const _TimelineItem(
          title: 'Regional Robotic Competition',
          subtitle: 'Runner Up',
          period: '2016',
          description:
              '• Constructed remote controlled car\n• Equipped with IR sensors and Arduino board',
          isLast: true,
          accentColor: Color(0xFFFFD700),
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String period;
  final String description;
  final bool isFirst;
  final bool isLast;
  final Color accentColor;

  const _TimelineItem({
    required this.title,
    required this.subtitle,
    required this.period,
    required this.description,
    this.isFirst = false,
    this.isLast = false,
    this.accentColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withOpacity(0.4),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(child: Container(width: 2, color: AppColors.border)),
            ],
          ),
          const SizedBox(width: 20),
          // Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: accentColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    period,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillsSection extends StatelessWidget {
  final List<String> skills = const [
    'Flutter',
    'Dart',
    'Kotlin',
    'Android',
    'iOS',
    'Flutter Web',
    'Firebase',
    'Riverpod',
    'BLoC',
    'REST API',
    'MVVM',
    'Clean Architecture',
    'DDD',
    'Room Database',
    'Retrofit',
    'Azure CI/CD',
    'Git',
    'RxJava',
    'Firestore',
    'FCM',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.lightbulb_outline,
              color: AppColors.accentLightest,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              'Skills',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: skills.map((skill) => _SkillChip(label: skill)).toList(),
        ),
      ],
    );
  }
}

class _SkillChip extends StatefulWidget {
  final String label;

  const _SkillChip({required this.label});

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: _isHovered
              ? AppColors.accent.withOpacity(0.2)
              : AppColors.bgCard,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: _isHovered ? AppColors.accent : AppColors.border,
          ),
        ),
        child: Text(
          widget.label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _isHovered ? AppColors.accent : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// CONTACT SECTION
// =============================================================================

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600;
    double horizontalPadding = isDesktop ? 100 : (isTablet ? 60 : 24);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 80,
      ),
      color: AppColors.bgPrimary,
      child: Column(
        children: [
          _SectionTitle(
            title: "Let's Work Together",
            subtitle: 'Contact',
            centered: true,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: isDesktop ? 600 : double.infinity,
            child: Text(
              'Have a project in mind? Let\'s create something amazing together. '
              'Feel free to reach out through any of the channels below.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 48),
          // Contact Cards
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _ContactCard(
                icon: Icons.email_outlined,
                title: 'Email',
                value: 'ranjan.ranjan19750@gmail.com',
                url: 'mailto:ranjan.ranjan19750@gmail.com',
                color: AppColors.accent,
              ),
              _ContactCard(
                icon: Icons.phone_outlined,
                title: 'Phone',
                value: '+91 9821951461',
                url: 'tel:+919821951461',
                color: const Color(0xFF10B981),
              ),
              _ContactCard(
                icon: FontAwesomeIcons.github,
                title: 'GitHub',
                value: '@raviranjan19750',
                url: 'https://github.com/raviranjan19750',
                color: AppColors.textPrimary,
              ),
              _ContactCard(
                icon: FontAwesomeIcons.linkedin,
                title: 'LinkedIn',
                value: '/in/raviranjan19750',
                url: 'https://linkedin.com/in/raviranjan19750',
                color: const Color(0xFF0077B5),
              ),
            ],
          ),
          const SizedBox(height: 48),
          // CTA Button
          _GradientButton(
            label: 'Send Message',
            icon: Icons.send_rounded,
            onTap: () => _launchURL('mailto:ranjan.ranjan19750@gmail.com'),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final String url;
  final Color color;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.url,
    required this.color,
  });

  @override
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _launchURL(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.bgSecondary,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered ? widget.color : AppColors.border,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: widget.color.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              Icon(
                widget.icon,
                size: 32,
                color: _isHovered ? widget.color : AppColors.textMuted,
              ),
              const SizedBox(height: 16),
              Text(
                widget.title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.value,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// FOOTER SECTION
// =============================================================================

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      color: AppColors.bgSecondary,
      child: Column(
        children: [
          const SocialLinks(),
          const SizedBox(height: 24),
          Text(
            '© ${DateTime.now().year} Ravi Ranjan • Built with Flutter 💙',
            style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SECTION TITLE
// =============================================================================

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool centered;

  const _SectionTitle({
    required this.title,
    required this.subtitle,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          subtitle.toUpperCase(),
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.accent,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// UTILITY FUNCTIONS
// =============================================================================

Future<void> _launchURL(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

Future<void> _downloadResume(BuildContext context) async {
  try {
    // For web, open the PDF directly
    const resumePath = '/assets/resume/resume_2025.pdf';
    final uri = Uri.parse(resumePath);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Fallback: try with full URL
      final fullUri = Uri.parse('${Uri.base}assets/resume/resume_2025.pdf');
      if (await canLaunchUrl(fullUri)) {
        await launchUrl(fullUri, mode: LaunchMode.externalApplication);
      } else {
        throw Exception('Could not open resume');
      }
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error opening resume: $e'),
          backgroundColor: AppColors.bgCard,
        ),
      );
    }
  }
}
