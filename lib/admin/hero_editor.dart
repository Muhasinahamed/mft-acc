import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class HeroEditor extends StatefulWidget {
  const HeroEditor({super.key});

  @override
  State<HeroEditor> createState() => _HeroEditorState();
}

class _HeroEditorState extends State<HeroEditor> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _subtitleCtrl;
  late TextEditingController _badgeCtrl;

  @override
  void initState() {
    super.initState();
    final content = context.read<ContentProvider>();
    _titleCtrl = TextEditingController(text: content.heroTitle);
    _subtitleCtrl = TextEditingController(text: content.heroSubtitle);
    _badgeCtrl = TextEditingController(text: content.heroBadge);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _subtitleCtrl.dispose();
    _badgeCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      await context.read<ContentProvider>().updateHeroContent(
        _titleCtrl.text,
        _subtitleCtrl.text,
        _badgeCtrl.text,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Hero content updated successfully!')),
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
                'Hero Section Editor',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _badgeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Badge Text',
                  hintText: 'Trusted Tax & Accounting — Since 2015',
                ),
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Badge text required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Main Title',
                  hintText: 'Simple, stress‑free accounting...',
                ),
                maxLines: 2,
                validator: (v) => v?.isEmpty ?? true ? 'Title required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _subtitleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Subtitle',
                  hintText: 'MFT_ACCOUNTING handles bookkeeping...',
                ),
                maxLines: 3,
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Subtitle required' : null,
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
