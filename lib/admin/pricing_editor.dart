import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';

class PricingEditor extends StatefulWidget {
  const PricingEditor({super.key});

  @override
  State<PricingEditor> createState() => _PricingEditorState();
}

class _PricingEditorState extends State<PricingEditor> {
  late List<Map<String, dynamic>> _plans;

  @override
  void initState() {
    super.initState();
    _plans = List.from(context.read<ContentProvider>().pricingPlans);
  }

  void _addPlan() {
    setState(() {
      _plans.add({
        'name': 'New Plan',
        'price': '₹0/mo',
        'features': ['Feature 1', 'Feature 2'],
        'featured': false,
      });
    });
  }

  void _removePlan(int index) {
    setState(() {
      _plans.removeAt(index);
    });
  }

  void _addFeature(int planIndex) {
    setState(() {
      (_plans[planIndex]['features'] as List).add('New Feature');
    });
  }

  void _removeFeature(int planIndex, int featureIndex) {
    setState(() {
      (_plans[planIndex]['features'] as List).removeAt(featureIndex);
    });
  }

  Future<void> _save() async {
    await context.read<ContentProvider>().updatePricing(_plans);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pricing updated successfully!')),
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
                  'Pricing Plans Editor',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _addPlan,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Plan'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _plans.length,
                itemBuilder: (context, index) {
                  final plan = _plans[index];
                  final features = plan['features'] as List;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: plan['name'],
                                  decoration: const InputDecoration(
                                    labelText: 'Plan Name',
                                  ),
                                  onChanged: (value) {
                                    _plans[index]['name'] = value;
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  initialValue: plan['price'],
                                  decoration: const InputDecoration(
                                    labelText: 'Price',
                                  ),
                                  onChanged: (value) {
                                    _plans[index]['price'] = value;
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                children: [
                                  const Text('Featured'),
                                  Switch(
                                    value: plan['featured'] ?? false,
                                    onChanged: (value) {
                                      setState(() {
                                        _plans[index]['featured'] = value;
                                      });
                                    },
                                  ),
                                ],
                              ),
                              IconButton(
                                onPressed: () => _removePlan(index),
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Text(
                                'Features:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () => _addFeature(index),
                                icon: const Icon(Icons.add),
                                label: const Text('Add Feature'),
                              ),
                            ],
                          ),
                          for (
                            int featureIndex = 0;
                            featureIndex < features.length;
                            featureIndex++
                          )
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: features[featureIndex],
                                      decoration: InputDecoration(
                                        labelText:
                                            'Feature ${featureIndex + 1}',
                                      ),
                                      onChanged: (value) {
                                        features[featureIndex] = value;
                                      },
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        _removeFeature(index, featureIndex),
                                    icon: const Icon(
                                      Icons.remove_circle,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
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
