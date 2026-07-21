import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class AboutEditor extends StatefulWidget {
  const AboutEditor({super.key});

  @override
  State<AboutEditor> createState() => _AboutEditorState();
}

class _AboutEditorState extends State<AboutEditor> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _desc1Ctrl;
  late TextEditingController _desc2Ctrl;

  @override
  void initState() {
    super.initState();
    final content = context.read<ContentProvider>();
    _titleCtrl = TextEditingController(text: content.aboutTitle);
    _desc1Ctrl = TextEditingController(text: content.aboutDescription1);
    _desc2Ctrl = TextEditingController(text: content.aboutDescription2);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _desc1Ctrl.dispose();
    _desc2Ctrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      await context.read<ContentProvider>().updateAbout(
        _titleCtrl.text,
        _desc1Ctrl.text,
        _desc2Ctrl.text,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('About section updated successfully!')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'About Section Editor',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Section Title'),
                validator: (v) => v?.isEmpty ?? true ? 'Title required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _desc1Ctrl,
                decoration: const InputDecoration(labelText: 'Description 1'),
                maxLines: 3,
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Description required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _desc2Ctrl,
                decoration: const InputDecoration(labelText: 'Description 2'),
                maxLines: 3,
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Description required' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
