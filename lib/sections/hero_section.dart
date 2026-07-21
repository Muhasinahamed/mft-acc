import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/cta_button.dart';
import '../providers/content_provider.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onCta;
  const HeroSection({super.key, required this.onCta});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 900;
    final theme = Theme.of(context);

    return Consumer<ContentProvider>(
      builder: (context, content, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      content.heroBadge,
                      style: TextStyle(
                        color: theme.brightness == Brightness.dark
                            ? AppTheme.textPrimary
                            : AppTheme.primary.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    content.heroTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 32 : 48,
                      fontWeight: FontWeight.w800,
                      color: theme.textTheme.headlineLarge?.color,
                      height: 1.1,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    content.heroSubtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.brightness == Brightness.dark
                          ? AppTheme.textSecondary
                          : theme.textTheme.bodyLarge?.color?.withValues(
                              alpha: 0.8,
                            ),
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      CtaButton(
                        label: 'Get a Free Consultation',
                        onPressed: onCta,
                      ),
                      TextButton(
                        onPressed: onCta,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        child: Text(
                          'See pricing →',
                          style: TextStyle(
                            color: theme.brightness == Brightness.dark
                                ? theme.textTheme.bodyLarge?.color
                                : AppTheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.brightness == Brightness.dark
                          ? const Color(0xFF0b1220)
                          : theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: theme.brightness == Brightness.dark
                            ? const Color(0xFF1f2937)
                            : theme.colorScheme.outline.withValues(alpha: 0.2),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: theme.brightness == Brightness.dark
                              ? Colors.black.withValues(alpha: 0.2)
                              : Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 20,
                      runSpacing: 12,
                      children: [
                        _Stat(
                          number: content.clientsCount,
                          label: 'happy clients',
                          theme: theme,
                          suffix: "+",
                        ),
                        _Stat(
                          number: content.filingRate,
                          label: 'on-time filings',
                          theme: theme,
                          suffix: "%",
                        ),
                        _Stat(
                          number: content.responseTime,
                          label: 'avg. response time',
                          theme: theme,
                          suffix: "hrs",
                        ),
                      ],
                    ),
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

class _Stat extends StatelessWidget {
  final String number;
  final String label;
  final ThemeData theme;
  final String suffix;
  const _Stat({
    required this.number,
    required this.label,
    required this.theme,
    this.suffix = "",
  });

  @override
  Widget build(BuildContext context) {
    final int targetValue =
        int.tryParse(number.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<int>(
          tween: IntTween(begin: 0, end: targetValue),
          duration: const Duration(seconds: 2),
          builder: (context, value, child) {
            return Text(
              "$value$suffix",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppTheme.primary,
              ),
            );
          },
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: theme.brightness == Brightness.dark
                ? AppTheme.textSecondary
                : theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
