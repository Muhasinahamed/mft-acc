import 'package:flutter/material.dart';
import 'package:mft/providers/content_provider.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  String _selectedPlan = 'General inquiry';

  @override
  void dispose() {
    // Don't forget to dispose controllers
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  // Heading
                  Text(
                    'Contact us',
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    style: TextStyle(
                      fontSize: isMobile ? 24 : 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tell us a bit about your needs and  we’ll get back within 24 hours.',
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Form
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Name + Email row
                        isMobile
                            ? Column(
                                children: [
                                  TextFormField(
                                    controller: _name,
                                    decoration: const InputDecoration(
                                      hintText: 'Your name',
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (v) =>
                                        (v == null || v.trim().isEmpty)
                                        ? 'Name required'
                                        : null,
                                  ),
                                  const SizedBox(height: 12),
                                  TextFormField(
                                    controller: _email,
                                    decoration: const InputDecoration(
                                      hintText: 'Email address',
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (v) =>
                                        (v == null || !v.contains('@'))
                                        ? 'Valid email required'
                                        : null,
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _name,
                                      decoration: const InputDecoration(
                                        hintText: 'Your name',
                                        border: OutlineInputBorder(),
                                      ),
                                      validator: (v) =>
                                          (v == null || v.trim().isEmpty)
                                          ? 'Name required'
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _email,
                                      decoration: const InputDecoration(
                                        hintText: 'Email address',
                                        border: OutlineInputBorder(),
                                      ),
                                      validator: (v) =>
                                          (v == null || !v.contains('@'))
                                          ? 'Valid email required'
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                        const SizedBox(height: 12),

                        // Dropdown
                        DropdownButtonFormField<String>(
                          value: context.watch<ContentProvider>().selectedPlan,
                          items: const [
                            DropdownMenuItem(
                              value: 'General inquiry',
                              child: Text('General inquiry'),
                            ),
                            DropdownMenuItem(
                              value: 'Starter',
                              child: Text('Starter plan'),
                            ),
                            DropdownMenuItem(
                              value: 'Growth',
                              child: Text('Growth plan'),
                            ),
                            DropdownMenuItem(
                              value: 'Scale',
                              child: Text('Scale plan'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              context.read<ContentProvider>().setSelectedPlan(
                                v,
                              );
                            }
                          },
                          decoration: const InputDecoration(
                            hintText: 'Topic',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Message
                        TextFormField(
                          controller: _message,
                          maxLines: 6,
                          decoration: const InputDecoration(
                            hintText: 'Your message',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) => (v == null || v.trim().length < 10)
                              ? 'Please add more details'
                              : null,
                        ),
                        const SizedBox(height: 20),

                        // Submit Button
                        Align(
                          alignment: isMobile
                              ? Alignment.center
                              : Alignment.centerLeft,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final plan = context
                                    .read<ContentProvider>()
                                    .selectedPlan;
                                final email = context
                                    .read<ContentProvider>()
                                    .companyEmail;
                                final subject = Uri.encodeComponent(
                                  'New inquiry: $_selectedPlan',
                                );
                                final body = Uri.encodeComponent(
                                  'Name: ${_name.text}\n'
                                  'Email: ${_email.text}\n'
                                  'Plan: $plan\n\n'
                                  '${_message.text}',
                                );
                                final uri = Uri.parse(
                                  'mailto:$email?subject=$subject&body=$body',
                                );

                                try {
                                  await launchUrl(uri);
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Opening your email app…',
                                        ),
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Could not launch email: $e',
                                        ),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                }
                              }
                            },
                            child: const Text('Send message'),
                          ),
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
