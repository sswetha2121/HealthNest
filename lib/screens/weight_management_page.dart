import 'package:flutter/material.dart';

class WeightManagementPage extends StatefulWidget {
  const WeightManagementPage({super.key});

  @override
  State<WeightManagementPage> createState() => _WeightManagementPageState();
}

class _WeightManagementPageState extends State<WeightManagementPage> {
  final List<Map<String, dynamic>> plans = [
    {
      'plan': 'Morning Walk 30 min',
      'benefit':
      'Burns calories, improves cardiovascular health, boosts mood.',
      'completed': false,
    },
    {
      'plan': 'Balanced Diet',
      'benefit':
      'Controls weight, provides essential nutrients, stabilizes energy levels.',
      'completed': false,
    },
    {
      'plan': 'Strength Training 20 min',
      'benefit': 'Builds muscle, increases metabolism, strengthens bones.',
      'completed': false,
    },
    {
      'plan': 'Hydration 8 Glasses Water',
      'benefit': 'Aids digestion, improves skin, boosts metabolism.',
      'completed': false,
    },
    {
      'plan': 'Evening Yoga 15 min',
      'benefit':
      'Reduces stress, improves flexibility, helps weight management.',
      'completed': false,
    },
  ];

  final TextEditingController planController = TextEditingController();
  final TextEditingController benefitController = TextEditingController();

  int get completedCount =>
      plans.where((plan) => plan['completed'] == true).length;

  void addNewPlan() {
    final planText = planController.text.trim();
    final benefitText = benefitController.text.trim();

    if (planText.isEmpty || benefitText.isEmpty) return;

    setState(() {
      plans.add({
        'plan': planText,
        'benefit': benefitText,
        'completed': false,
      });
      planController.clear();
      benefitController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text(
          'Weight Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Progress Tracker
            Card(
              color: Colors.green.shade100,
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Plans Completed: $completedCount / ${plans.length}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: completedCount / plans.length,
                      minHeight: 15,
                      backgroundColor: Colors.green.shade200,
                      color: Colors.green.shade700,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Add New Plan
            Card(
              color: Colors.green.shade50,
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    TextField(
                      controller: planController,
                      decoration: const InputDecoration(
                        labelText: 'New Plan Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: benefitController,
                      decoration: const InputDecoration(
                        labelText: 'Benefits',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 12)),
                      onPressed: addNewPlan,
                      child: const Text('Add Plan'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            // Plans List
            Expanded(
              child: ListView.builder(
                itemCount: plans.length,
                itemBuilder: (context, index) {
                  final plan = plans[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ExpansionTile(
                      leading: Checkbox(
                        value: plan['completed'],
                        activeColor: Colors.green.shade700,
                        onChanged: (val) {
                          setState(() {
                            plan['completed'] = val;
                          });
                        },
                      ),
                      title: Text(
                        plan['plan'],
                        style: TextStyle(
                          decoration: plan['completed']
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Benefits: ${plan['benefit']}',
                                style: const TextStyle(fontSize: 16),
                              ),
                              const SizedBox(height: 8),
                              if (plan['completed'])
                                Text(
                                  '🎉 Completed! Keep it up!',
                                  style: TextStyle(
                                      color: Colors.green.shade800,
                                      fontWeight: FontWeight.bold),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                setState(() {
                  for (var plan in plans) {
                    plan['completed'] = false;
                  }
                });
              },
              child: const Text('Reset All Plans'),
            ),
          ],
        ),
      ),
    );
  }
}
