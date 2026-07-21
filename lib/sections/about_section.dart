import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/content_provider.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.03).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  void _onEnter(PointerEvent details) {
    _hoverController.forward();
  }

  void _onExit(PointerEvent details) {
    _hoverController.reverse();
  }

  Widget _buildIconContainer() {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: AnimatedBuilder(
        animation: _hoverController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Color.lerp(
                    const Color(0xFF1f2937),
                    AppTheme.primary,
                    _glowAnimation.value * 0.8,
                  )!,
                  width: 1.5 + 1.0 * _glowAnimation.value,
                ),
                gradient: RadialGradient(
                  center: const Alignment(-0.8, -0.8),
                  radius: 1.2,
                  colors: [
                    AppTheme.primary.withValues(
                      alpha: 0.15 * _glowAnimation.value,
                    ),
                    const Color(0xFF0b1220),
                    const Color(0xFF0f172a),
                    const Color(0xFF1a2332),
                  ],
                  stops: [0, 0.3, 0.7, 1],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(
                      alpha: 0.2 * _glowAnimation.value,
                    ),
                    blurRadius: 24 * _glowAnimation.value,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primary.withValues(
                      alpha: 0.1 + 0.2 * _glowAnimation.value,
                    ),
                    border: Border.all(
                      color: AppTheme.primary.withValues(
                        alpha: 0.3 + 0.4 * _glowAnimation.value,
                      ),
                      width: 2 + 1 * _glowAnimation.value,
                    ),
                  ),
                  child: Icon(
                    Icons.shield_outlined,
                    size: 60 + 4 * _glowAnimation.value,
                    color: AppTheme.primary.withValues(
                      alpha: 0.8 + 0.2 * _glowAnimation.value,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContentSection(
    ThemeData theme,
    bool isMobile,
    ContentProvider content,
  ) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: 1.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            content.aboutTitle,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: isMobile ? 24 : 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            content.aboutDescription1,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.6,
              color: theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: .05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.primary.withValues(alpha: .2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.verified_outlined,
                  color: AppTheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    content.aboutDescription2,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildFeaturesList(theme),
        ],
      ),
    );
  }

  Widget _buildFeaturesList(ThemeData theme) {
    final features = [
      {'icon': Icons.speed_outlined, 'text': 'Fast turnaround times'},
      {'icon': Icons.lock_outline, 'text': 'Secure & compliant processes'},
      {
        'icon': Icons.support_agent_outlined,
        'text': '24/7 professional support',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: features.map((feature) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Icon(
                feature['icon'] as IconData,
                size: 18,
                color: theme.textTheme.bodyMedium?.color?.withValues(alpha: .6),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  feature['text'] as String,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodyMedium?.color?.withValues(
                      alpha: .7,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final theme = Theme.of(context);

    return Consumer<ContentProvider>(
      builder: (context, content, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isMobile)
                    _buildContentSection(theme, isMobile, content)
                  else
                    Expanded(child: _buildIconContainer()),
                  SizedBox(width: isMobile ? 0 : 20, height: isMobile ? 20 : 0),
                  if (isMobile)
                    _buildIconContainer()
                  else
                    Expanded(
                      child: _buildContentSection(theme, isMobile, content),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
