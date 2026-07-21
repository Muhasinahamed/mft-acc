import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/card_widgets.dart';
import '../providers/content_provider.dart';

class PricingSection extends StatelessWidget {
  final void Function(String) onSelectPlan;
  const PricingSection({super.key, required this.onSelectPlan});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cols = w < 900 ? 1 : 3;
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
                  'Simple pricing',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: theme.textTheme.headlineMedium?.color,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Flat monthly plans. Cancel anytime.',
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
                    childAspectRatio: w >= 1200
                        ? 0.95 // Desktop full screen
                        : w <= 900
                        ? 0.85 // Tablet landscape
                        : w <= 600
                        ? 0.85 // Tablet portrait
                        : 0.75,
                  ),
                  itemCount: content.pricingPlans.length,
                  itemBuilder: (context, index) {
                    final plan = content.pricingPlans[index];
                    return PricingCard(
                      name: plan['name'],
                      price: plan['price'],
                      featured: plan['featured'] ?? false,
                      features: List<String>.from(plan['features']),
                      onSelect: () {
                        context.read<ContentProvider>().setSelectedPlan(
                          plan['name'],
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${plan['name']} selected')),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
