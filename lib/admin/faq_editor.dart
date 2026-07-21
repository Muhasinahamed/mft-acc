import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class FAQEditor extends StatefulWidget {
  const FAQEditor({super.key});

  @override
  State<FAQEditor> createState() => _FAQEditorState();
}

class _FAQEditorState extends State<FAQEditor> {
  late List<Map<String, String>> _faqs;

  @override
  void initState() {
    super.initState();
    _faqs = List.from(context.read<ContentProvider>().faqs);
  }

  void _addFAQ() {
    setState(() {
      _faqs.add({
        'question': 'New question?',
        'answer': 'Answer to the new question.',
      });
    });
  }

  void _removeFAQ(int index) {
    setState(() {
      _faqs.removeAt(index);
    });
  }

  Future<void> _save() async {
    await context.read<ContentProvider>().updateFAQs(_faqs);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('FAQs updated successfully!')),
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
                  'FAQs Editor',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _addFAQ,
                  icon: const Icon(Icons.add),
                  label: const Text('Add FAQ'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _faqs.length,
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
                                  'FAQ ${index + 1}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => _removeFAQ(index),
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            initialValue: _faqs[index]['question'],
                            decoration: const InputDecoration(
                              labelText: 'Question',
                            ),
                            onChanged: (value) {
                              _faqs[index]['question'] = value;
                            },
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            initialValue: _faqs[index]['answer'],
                            decoration: const InputDecoration(
                              labelText: 'Answer',
                            ),
                            maxLines: 3,
                            onChanged: (value) {
                              _faqs[index]['answer'] = value;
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
