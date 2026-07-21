import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class ServicesEditor extends StatefulWidget {
  const ServicesEditor({super.key});

  @override
  State<ServicesEditor> createState() => _ServicesEditorState();
}

class _ServicesEditorState extends State<ServicesEditor> {
  late List<Map<String, dynamic>> _services;

  @override
  void initState() {
    super.initState();
    _services = List.from(context.read<ContentProvider>().services);
  }

  void _addService() {
    setState(() {
      _services.add({
        'icon': 'star',
        'title': 'New Service',
        'description': 'Service description',
      });
    });
  }

  void _removeService(int index) {
    setState(() {
      _services.removeAt(index);
    });
  }

  Future<void> _save() async {
    await context.read<ContentProvider>().updateServices(_services);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Services updated successfully!')),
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
                  'Services Editor',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _addService,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Service'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _services.length,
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
                                child: TextFormField(
                                  initialValue: _services[index]['title'],
                                  decoration: const InputDecoration(
                                    labelText: 'Service Title',
                                  ),
                                  onChanged: (value) {
                                    _services[index]['title'] = value;
                                  },
                                ),
                              ),
                              IconButton(
                                onPressed: () => _removeService(index),
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            initialValue: _services[index]['icon'],
                            decoration: const InputDecoration(
                              labelText: 'Icon Name',
                              hintText: 'receipt_long, calculate, etc.',
                            ),
                            onChanged: (value) {
                              _services[index]['icon'] = value;
                            },
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            initialValue: _services[index]['description'],
                            decoration: const InputDecoration(
                              labelText: 'Description',
                            ),
                            maxLines: 2,
                            onChanged: (value) {
                              _services[index]['description'] = value;
                            },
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
