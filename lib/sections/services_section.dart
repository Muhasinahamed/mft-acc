import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/card_widgets.dart';
import '../providers/content_provider.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  IconData _getIconFromString(String iconName) {
    switch (iconName) {
      case 'receipt_long':
        return Icons.receipt_long;
      case 'calculate':
        return Icons.calculate;
      case 'query_stats':
        return Icons.query_stats;
      case 'gavel':
        return Icons.gavel;
      case 'support_agent':
        return Icons.support_agent;
      case 'rocket_launch':
        return Icons.rocket_launch;
      default:
        return Icons.business;
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cols = w < 700
        ? 1
        : w < 1100
        ? 2
        : 3;
    final theme = Theme.of(context);

    return Consumer<ContentProvider>(
      builder: (context, content, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Services',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: theme.textTheme.headlineMedium?.color,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Everything you need to stay compliant and make smarter decisions.',
                  style: TextStyle(
                    color: theme.textTheme.bodyLarge?.color?.withValues(
                      alpha: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.3,
                  ),
                  itemCount: content.services.length,
                  itemBuilder: (_, i) => ServiceCard(
                    icon: _getIconFromString(content.services[i]['icon']),
                    title: content.services[i]['title'],
                    desc: content.services[i]['description'],
                    image: content.services[i]['image'],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
