import 'package:flutter/material.dart';
import 'package:mft/providers/content_provider.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';

class ResponsiveNavBar extends StatelessWidget implements PreferredSizeWidget {
  final void Function(String sectionId) onNavigate;
  const ResponsiveNavBar({super.key, required this.onNavigate});

  @override
  Size get preferredSize => const Size.fromHeight(70); // ⬆️ Taller navbar

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final items = [
      ('Services', 'services'),
      ('About', 'about'),
      ('Pricing', 'pricing'),
      ('Testimonials', 'testimonials'),
      ('Contact', 'contact'),
    ];

    return AppBar(
      backgroundColor: Colors.white, // ✅ Light theme
      elevation: 20,
      automaticallyImplyLeading: false,
      titleSpacing: 20,
      title: Row(
        children: [
          // ✅ Logo + Brand
          Row(
            children: [
              Image.asset(
                'assets/logo.png', // <-- your PNG file
                height: 150, // adjust size
                fit: BoxFit.contain,
              ),
            ],
          ),
          const Spacer(),
          // ✅ Desktop menu
          if (!isMobile)
            Row(
              children: [
                for (final it in items)
                  TextButton(
                    onPressed: () => onNavigate(it.$2),
                    child: Text(
                      it.$1,
                      style: const TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    // Update provider state
                    context.read<ContentProvider>().setSelectedPlan(
                      'General inquiry',
                    );

                    // Navigate to contact section
                    onNavigate('contact');
                  },
                  child: const Text(
                    'Free Consultation',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            )
          else
            _MobileMenu(items: items, onNavigate: onNavigate),
        ],
      ),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  final List<(String, String)> items;
  final void Function(String) onNavigate;
  const _MobileMenu({required this.items, required this.onNavigate});

  void _openMenu(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .4), // dim background
      builder: (ctx) {
        return Align(
          alignment: Alignment.centerRight,
          child: FractionallySizedBox(
            widthFactor: 0.75, // ⬅️ take 75% of screen width
            heightFactor: 1,
            child: Material(
              color: Colors.white,
              elevation: 8,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Close button
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.black),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Menu items
                      for (final it in items)
                        ListTile(
                          title: Text(
                            it.$1,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(ctx);
                            onNavigate(it.$2);
                          },
                        ),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(ctx);
                          context.read<ContentProvider>().setSelectedPlan(
                            'General inquiry',
                          );
                          onNavigate('contact');
                        },
                        child: const Text(
                          'Free Consultation',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu, color: Colors.black, size: 28),
      onPressed: () => _openMenu(context),
    );
  }
}
