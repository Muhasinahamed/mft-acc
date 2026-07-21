import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class TestimonialsEditor extends StatefulWidget {
  const TestimonialsEditor({super.key});

  @override
  State<TestimonialsEditor> createState() => _TestimonialsEditorState();
}

class _TestimonialsEditorState extends State<TestimonialsEditor> {
  late List<Map<String, String>> _testimonials;

  @override
  void initState() {
    super.initState();
    _testimonials = List.from(context.read<ContentProvider>().testimonials);
  }

  void _addTestimonial() {
    setState(() {
      _testimonials.add({
        'quote': 'New testimonial quote',
        'name': 'Client Name',
        'role': 'Job Title, Company',
      });
    });
  }

  void _removeTestimonial(int index) {
    setState(() {
      _testimonials.removeAt(index);
    });
  }

  Future<void> _save() async {
    await context.read<ContentProvider>().updateTestimonials(_testimonials);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Testimonials updated successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Testimonials Editor',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _addTestimonial,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Testimonial'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _testimonials.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Testimonial ${index + 1}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => _removeTestimonial(index),
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            initialValue: _testimonials[index]['quote'],
                            decoration: const InputDecoration(
                              labelText: 'Quote',
                            ),
                            maxLines: 3,
                            onChanged: (value) {
                              _testimonials[index]['quote'] = value;
                            },
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: _testimonials[index]['name'],
                                  decoration: const InputDecoration(
                                    labelText: 'Client Name',
                                  ),
                                  onChanged: (value) {
                                    _testimonials[index]['name'] = value;
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: TextFormField(
                                  initialValue: _testimonials[index]['role'],
                                  decoration: const InputDecoration(
                                    labelText: 'Role & Company',
                                  ),
                                  onChanged: (value) {
                                    _testimonials[index]['role'] = value;
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Save All Changes'),
            ),
          ],
        ),
      ),
    );
  }
}
