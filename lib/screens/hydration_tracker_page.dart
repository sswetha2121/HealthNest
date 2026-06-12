import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class HydrationTrackerPage extends StatefulWidget {
  const HydrationTrackerPage({super.key});

  @override
  State<HydrationTrackerPage> createState() => _HydrationTrackerPageState();
}

class _HydrationTrackerPageState extends State<HydrationTrackerPage> {
  int glasses = 0;
  int goal = 8;

  /// ✏️ Opens dialog for user to manually set their daily goal
  void _setGoalDialog() {
    final controller = TextEditingController(text: goal.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Set Your Daily Water Goal 💧"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Enter number of glasses (1–50)",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final input = int.tryParse(controller.text);
              if (input != null && input > 0 && input <= 50) {
                setState(() {
                  goal = input;
                  glasses = 0; // Reset progress when goal changes
                });
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please enter a valid number between 1 and 50"),
                    backgroundColor: Colors.redAccent,
                  ),
                );
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double progress = glasses / goal;
    String message = '';
    if (glasses == 0) {
      message = "Let’s start hydrating 💧";
    } else if (glasses < goal / 2) {
      message = "Keep going! You’re doing great 🌿";
    } else if (glasses < goal) {
      message = "Almost there! Stay hydrated 💦";
    } else {
      message = "Goal reached! Fantastic job 🥳";
    }

    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text(
          'Hydration Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
        backgroundColor: Colors.blue.shade700,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            tooltip: "Set Goal",
            icon: const Icon(Icons.settings),
            onPressed: _setGoalDialog, // ⚙️ Tap to set goal
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // 💧 Circular Progress
            Center(
              child: CircularPercentIndicator(
                radius: 130.0,
                lineWidth: 18.0,
                percent: progress.clamp(0.0, 1.0),
                animation: true,
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: Colors.blue.shade100,
                progressColor: Colors.blueAccent,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.water_drop_rounded,
                        color: Colors.blue.shade700, size: 50),
                    const SizedBox(height: 10),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.blue.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 🧃 Info
            Text(
              "Glasses: $glasses / $goal",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: Colors.blueGrey.shade600,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 40),

            // ➕ Add / 🔁 Reset Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.local_drink_rounded, size: 22),
                  onPressed: () {
                    if (glasses < goal) {
                      setState(() {
                        glasses++;
                      });
                    }
                  },
                  label: const Text(
                    'Add Glass',
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade400,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.refresh_rounded, size: 22),
                  onPressed: () {
                    setState(() {
                      glasses = 0;
                    });
                  },
                  label: const Text(
                    'Reset',
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50),

            // 💦 Small grid of drops
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: List.generate(goal, (index) {
                  bool filled = index < glasses;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    decoration: BoxDecoration(
                      color: filled
                          ? Colors.blue.shade400
                          : Colors.blue.shade100.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: filled
                          ? [
                        BoxShadow(
                          color: Colors.blue.shade200,
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        )
                      ]
                          : [],
                    ),
                    child: Icon(
                      filled
                          ? Icons.water_drop_rounded
                          : Icons.water_drop_outlined,
                      color: filled ? Colors.white : Colors.blue.shade400,
                      size: 28,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
