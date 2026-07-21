import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GlowyHoverCard extends StatefulWidget {
  final Widget child;
  final BorderRadiusGeometry borderRadius;

  const GlowyHoverCard({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  @override
  GlowyHoverCardState createState() => GlowyHoverCardState();
}

class GlowyHoverCardState extends State<GlowyHoverCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;
  late Animation<double> _scaleAnimation;

  Offset _cursorPosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.03,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onEnter(PointerEvent event) {
    _cursorPosition = event.localPosition;
    _controller.forward();
    setState(() {});
  }

  void _onExit(PointerEvent _) {
    _controller.reverse();
  }

  void _onHover(PointerEvent event) {
    _cursorPosition = event.localPosition;
    if (!_controller.isAnimating && _controller.value == 0.0) {
      _controller.forward();
    }
    setState(() {});
  }

  void _onTapDown(TapDownDetails details) {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      _cursorPosition = renderBox.globalToLocal(details.globalPosition);
      _controller.forward();
      // auto hide after a short delay so it doesn't stay on mobile forever
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) _controller.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: _onTapDown, // mobile touch fallback
      child: MouseRegion(
        //cursor: SystemMouseCursors.click,
        onEnter: _onEnter,
        onExit: _onExit,
        onHover: _onHover,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final glowValue = _glowAnimation.value;
            final scaleValue = _scaleAnimation.value;

            return Transform.scale(
              scale: scaleValue,
              child: CustomPaint(
                painter: _CursorGlowPainter(
                  glowIntensity: glowValue,
                  cursorPosition: _cursorPosition,
                  borderRadius: widget.borderRadius,
                  // Use a dark semi-transparent color for a subtle glow
                  glowColor: const Color(0xFF3D9EFF),
                ),
                child: ClipRRect(
                  borderRadius: widget.borderRadius,
                  child: child,
                ),
              ),
            );
          },
          child: widget.child,
        ),
      ),
    );
  }
}

class _CursorGlowPainter extends CustomPainter {
  final double glowIntensity;
  final Offset cursorPosition;
  final BorderRadiusGeometry borderRadius;
  final Color glowColor;

  _CursorGlowPainter({
    required this.glowIntensity,
    required this.cursorPosition,
    required this.borderRadius,
    required this.glowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (glowIntensity <= 0) return;

    final Rect rect = Offset.zero & size;
    final BorderRadius resolved = borderRadius.resolve(TextDirection.ltr);
    final RRect rRect = resolved.toRRect(rect);

    // Clamp glow center so glow stays near edges without spilling too far
    final center = Offset(
      cursorPosition.dx.clamp(10, size.width - 10),
      cursorPosition.dy.clamp(10, size.height - 10),
    );
    final darkGlowColor =
        Colors.blue.shade900; // Replace with your preferred dark color

    final Paint paint = Paint()
      // Use radial gradient mimicking a glow ring close to border
      ..shader = RadialGradient(
        center: Alignment(
          (center.dx / size.width) * 2 - 1,
          (center.dy / size.height) * 2 - 1,
        ),
        radius: 0.4, // Smaller radius for focused border glow
        colors: [
          darkGlowColor.withValues(
            alpha: 1.0 * glowIntensity,
          ), // full strong opacity
          darkGlowColor.withValues(alpha: 0.7 * glowIntensity), // fade outward
          Colors.transparent,
        ],
        stops: const [0.0, 0.8, 1.0],
      ).createShader(rect)
      ..maskFilter = MaskFilter.blur(
        BlurStyle.normal,
        12 * glowIntensity,
      ); // reduced blur

    // Draw the glow strictly around the card edges (rounded rect)
    canvas.drawRRect(rRect, paint);
  }

  @override
  bool shouldRepaint(covariant _CursorGlowPainter oldDelegate) {
    return oldDelegate.glowIntensity != glowIntensity ||
        oldDelegate.cursorPosition != cursorPosition;
  }
}

// -------- ServiceCard with glow hover -----------

class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final String? image;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GlowyHoverCard(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.black87,
        ),
        child: Stack(
          children: [
            if (image != null)
              Positioned.fill(child: Image.asset(image!, fit: BoxFit.cover)),
            Positioned.fill(
              child: Container(color: Colors.black.withValues(alpha: 0.4)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: Colors.white, size: 28),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -------- TestimonialCard with glow hover -----------

class TestimonialCard extends StatelessWidget {
  final String quote;
  final String name;
  final String role;

  const TestimonialCard({
    super.key,
    required this.quote,
    required this.name,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return GlowyHoverCard(
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 4,
        margin: EdgeInsets.zero,
        color: AppTheme.surface,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.format_quote,
                color: AppTheme.primary.withValues(alpha: 0.3),
                size: 32,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  quote,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    role,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------- PricingCard with glow hover -----------

class PricingCard extends StatelessWidget {
  final String name;
  final String price;
  final List<String> features;
  final bool featured;
  final VoidCallback onSelect;

  const PricingCard({
    super.key,
    required this.name,
    required this.price,
    required this.features,
    this.featured = false,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final borderRad = BorderRadius.circular(12);
    return GlowyHoverCard(
      borderRadius: borderRad,
      child: Card(
        elevation: featured ? 8 : 2,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: borderRad),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: borderRad,
            gradient: featured
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.primary.withValues(alpha: 0.1),
                      AppTheme.surface,
                    ],
                  )
                : null,
            border: featured
                ? Border.all(color: AppTheme.primary, width: 2)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (featured)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'POPULAR',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              if (featured) const SizedBox(height: 16),
              Text(
                name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: featured
                      ? AppTheme.primary
                      : AppTheme.lightTextPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.lightTextPrimary,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: features.map((feature) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: AppTheme.secondary,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              feature,
                              style: const TextStyle(
                                color: AppTheme.lightTextSecondary,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onSelect,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: featured
                        ? AppTheme.primary
                        : AppTheme.surface,
                    foregroundColor: featured
                        ? Colors.white
                        : AppTheme.textPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: featured
                          ? BorderSide.none
                          : BorderSide(color: AppTheme.border),
                    ),
                  ),
                  child: Text(
                    'Choose ${name.toLowerCase()}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
