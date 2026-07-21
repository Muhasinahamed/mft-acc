import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';
import '../admin/hero_editor.dart';
import '../admin/services_editor.dart';
import '../admin/about_editor.dart';
import '../admin/stats_editor.dart';
import '../admin/testimonials_editor.dart';
import '../admin/pricing_editor.dart';
import '../admin/contact_editor.dart';
import '../admin/faq_editor.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;

  final List<String> _sections = [
    "Hero Content",
    "Services",
    "About Us",
    "Stats",
    "Testimonials",
    "Pricing",
    "Contact Info",
    "FAQs",
  ];

  final List<Widget> _editors = [
    const HeroEditor(),
    const ServicesEditor(),
    const AboutEditor(),
    const StatsEditor(),
    const TestimonialsEditor(),
    const PricingEditor(),
    const ContactEditor(),
    const FAQEditor(),
  ];

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut(); // ✅ AuthGate will handle redirect
  }

  @override
  void initState() {
    super.initState();
    if (FirebaseAuth.instance.currentUser != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<ContentProvider>().loadFromFirestore();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      drawer: isMobile
          ? Drawer(
              child: ListView(
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: Colors.blue),
                    child: Text(
                      'Admin Panel',
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ),
                  for (int i = 0; i < _sections.length; i++)
                    ListTile(
                      leading: const Icon(Icons.edit),
                      title: Text(_sections[i]),
                      selected: _selectedIndex == i,
                      onTap: () {
                        setState(() => _selectedIndex = i);
                        Navigator.pop(context);
                      },
                    ),
                ],
              ),
            )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              labelType: NavigationRailLabelType.all,
              destinations: _sections
                  .map(
                    (s) => NavigationRailDestination(
                      icon: const Icon(Icons.edit),
                      label: Text(s),
                    ),
                  )
                  .toList(),
            ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _editors[_selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}
