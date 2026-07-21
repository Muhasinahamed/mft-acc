import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';
import '../sections/hero_section.dart';
import '../sections/services_section.dart';
import '../sections/about_section.dart';
import '../sections/testimonials_section.dart';
import '../sections/pricing_section.dart';
import '../sections/contact_section.dart';
import '../sections/faq_section.dart';
import '../widgets/responsive_navbar.dart';
import '../widgets/footer.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scroll = ScrollController();
  final _keys = {
    'services': GlobalKey(),
    'about': GlobalKey(),
    'pricing': GlobalKey(),
    'testimonials': GlobalKey(),
    'contact': GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    // Load content when page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContentProvider>().loadFromFirestore();
    });
  }

  void _goTo(String id) {
    final key = _keys[id];
    if (key == null) return;
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.1,
      );
    }
  }

  void _selectPlan(String plan) {
    _goTo('contact');
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Selected plan: $plan')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResponsiveNavBar(onNavigate: _goTo),
      body: Consumer<ContentProvider>(
        builder: (context, content, child) {
          return SingleChildScrollView(
            controller: _scroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HeroSection(onCta: () => _goTo('contact')),
                _Anchor(
                  key: _keys['services']!,
                  child: const ServicesSection(),
                ),
                _Anchor(key: _keys['about']!, child: const AboutSection()),
                _Anchor(
                  key: _keys['testimonials']!,
                  child: const TestimonialsSection(),
                ),
                _Anchor(
                  key: _keys['pricing']!,
                  child: PricingSection(onSelectPlan: _selectPlan),
                ),
                _Anchor(key: _keys['contact']!, child: const ContactSection()),
                const FaqSection(),
                Footer(onNavTap: _goTo),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Anchor extends StatelessWidget {
  final Widget child;
  const _Anchor({super.key, required this.child});

  @override
  Widget build(BuildContext context) => child;
}
