import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/content_provider.dart';

class Footer extends StatelessWidget {
  final void Function(String id) onNavTap;

  const Footer({super.key, required this.onNavTap});

  // Safe URL launcher
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = context.watch<ContentProvider>();

    final email = content.companyEmail;
    final phone = content.companyPhone;
    final linkedin = content.linkedin;

    return Container(
      color: Colors.blueGrey.shade900,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            "MFT-ACCOUNTING",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          // Navigation links
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final link in [
                ('Services', 'services'),
                ('About', 'about'),
                ('Testimonials', 'testimonials'),
                ('Pricing', 'pricing'),
                ('Contact', 'contact'),
              ])
                TextButton(
                  onPressed: () => onNavTap(link.$2),
                  child: Text(
                    link.$1,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 20),

          // Contact Info
          InkWell(
            onTap: () => _launchUrl("mailto:$email"),
            child: Text(
              "📧 $email",
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          InkWell(
            onTap: () => _launchUrl("tel:$phone"),
            child: Text(
              "📞 $phone",
              style: const TextStyle(color: Colors.white70),
            ),
          ),

          const SizedBox(height: 20),

          // Social Links
          InkWell(
            onTap: () => launchUrl(Uri.parse(linkedin)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/icons/linkedin.png", // <-- your LinkedIn logo
                  height: 20,
                  color: Colors.white, // keep branding consistent
                ),
                const SizedBox(width: 8),
                const Text(
                  "Follow us on LinkedIn",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
