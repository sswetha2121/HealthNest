import 'package:flutter/material.dart';

class SymptomTrackerPage extends StatefulWidget {
  const SymptomTrackerPage({super.key});

  @override
  State<SymptomTrackerPage> createState() => _SymptomTrackerPageState();
}

class _SymptomTrackerPageState extends State<SymptomTrackerPage> {
  final TextEditingController symptomController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  String selectedSeverity = 'Mild';

  final List<Map<String, dynamic>> logs = [];

  void addLog() {
    if (symptomController.text.isEmpty) return;

    setState(() {
      logs.add({
        'symptom': symptomController.text,
        'severity': selectedSeverity,
        'notes': notesController.text,
        'date': DateTime.now(),
      });
      symptomController.clear();
      notesController.clear();
      selectedSeverity = 'Mild';
    });
  }

  String formatDateTime(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')} '
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text(
          'Symptom Tracker',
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
            // Input Section
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    TextField(
                      controller: symptomController,
                      decoration: const InputDecoration(
                        labelText: 'Enter Symptom',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: notesController,
                      decoration: const InputDecoration(
                        labelText: 'Notes (Optional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text('Severity: ', style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 10),
                        DropdownButton<String>(
                          value: selectedSeverity,
                          items: ['Mild', 'Moderate', 'Severe']
                              .map((s) => DropdownMenuItem(
                            value: s,
                            child: Text(s),
                          ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                selectedSeverity = val;
                              });
                            }
                          },
                        ),
                        const Spacer(),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade700),
                          onPressed: addLog,
                          child: const Text('Add'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: logs.isEmpty
                  ? const Center(
                child: Text(
                  'No symptoms logged yet.',
                  style: TextStyle(fontSize: 16),
                ),
              )
                  : ListView.builder(
                itemCount: logs.length,
                itemBuilder: (context, index) {
                  final log = logs[logs.length - 1 - index]; // Latest first
                  final formattedDate = formatDateTime(log['date']);
                  return Dismissible(
                    key: UniqueKey(),
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) {
                      setState(() => logs.remove(log));
                    },
                    child: Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ExpansionTile(
                        leading: Icon(
                          Icons.medical_information,
                          color: log['severity'] == 'Severe'
                              ? Colors.red
                              : log['severity'] == 'Moderate'
                              ? Colors.orange
                              : Colors.green.shade700,
                        ),
                        title: Text(
                          log['symptom'],
                          style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.none),
                        ),
                        subtitle: Text('Severity: ${log['severity']}'),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Notes: ${log['notes'].isEmpty ? 'None' : log['notes']}'),
                                const SizedBox(height: 6),
                                Text('Logged on: $formattedDate'),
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
          ],
        ),
      ),
    );
  }
}
