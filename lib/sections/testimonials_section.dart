import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/card_widgets.dart';
import '../providers/content_provider.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cols = w < 900 ? 1 : 2;
    final theme = Theme.of(context);

    return Consumer<ContentProvider>(
      builder: (context, content, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What clients say',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: theme.textTheme.headlineMedium?.color,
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
                    childAspectRatio: 1.5,
                  ),
                  itemCount: content.testimonials.length,
                  itemBuilder: (_, i) => TestimonialCard(
                    quote: content.testimonials[i]['quote']!,
                    name: content.testimonials[i]['name']!,
                    role: content.testimonials[i]['role']!,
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
