import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class StatsEditor extends StatefulWidget {
  const StatsEditor({super.key});

  @override
  State<StatsEditor> createState() => _StatsEditorState();
}

class _StatsEditorState extends State<StatsEditor> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _clientsCtrl;
  late TextEditingController _filingCtrl;
  late TextEditingController _responseCtrl;

  @override
  void initState() {
    super.initState();
    final content = context.read<ContentProvider>();
    _clientsCtrl = TextEditingController(text: content.clientsCount);
    _filingCtrl = TextEditingController(text: content.filingRate);
    _responseCtrl = TextEditingController(text: content.responseTime);
  }

  @override
  void dispose() {
    _clientsCtrl.dispose();
    _filingCtrl.dispose();
    _responseCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      await context.read<ContentProvider>().updateStats(
        _clientsCtrl.text,
        _filingCtrl.text,
        _responseCtrl.text,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Stats updated successfully!')),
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
                'Stats Editor',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _clientsCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Happy Clients',
                        hintText: '250+',
                      ),
                      validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _filingCtrl,
                      decoration: const InputDecoration(
                        labelText: 'On-time Filings',
                        hintText: '98%',
                      ),
                      validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _responseCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Response Time',
                        hintText: '24h',
                      ),
                      validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                    ),
                  ),
                ],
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
