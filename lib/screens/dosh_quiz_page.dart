import 'package:flutter/material.dart';

class DoshaQuizPage extends StatefulWidget {
  final Function(String dosha)? onDoshaSelected;

  const DoshaQuizPage({super.key, this.onDoshaSelected});

  @override
  State<DoshaQuizPage> createState() => _DoshaQuizPageState();
}

class _DoshaQuizPageState extends State<DoshaQuizPage> {
  int currentQuestion = 0;

  Map<String, int> scores = {
    'Vata': 0,
    'Pitta': 0,
    'Kapha': 0,
  };

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Your body frame is generally...',
      'options': [
        {'text': 'Thin, light', 'dosha': 'Vata'},
        {'text': 'Medium, muscular', 'dosha': 'Pitta'},
        {'text': 'Sturdy, broad', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your skin is usually...',
      'options': [
        {'text': 'Dry, rough', 'dosha': 'Vata'},
        {'text': 'Warm, reddish', 'dosha': 'Pitta'},
        {'text': 'Smooth, oily', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your digestion is...',
      'options': [
        {'text': 'Irregular, variable', 'dosha': 'Vata'},
        {'text': 'Strong, quick', 'dosha': 'Pitta'},
        {'text': 'Slow, steady', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your sleep patterns are...',
      'options': [
        {'text': 'Light, irregular', 'dosha': 'Vata'},
        {'text': 'Moderate, can be disturbed', 'dosha': 'Pitta'},
        {'text': 'Deep and long', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your personality is usually...',
      'options': [
        {'text': 'Creative, anxious', 'dosha': 'Vata'},
        {'text': 'Ambitious, competitive', 'dosha': 'Pitta'},
        {'text': 'Calm, patient', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your energy levels during the day are...',
      'options': [
        {'text': 'Erratic, bursts of energy', 'dosha': 'Vata'},
        {'text': 'High and intense', 'dosha': 'Pitta'},
        {'text': 'Steady but slow', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your emotional response to stress is...',
      'options': [
        {'text': 'Anxious, worried', 'dosha': 'Vata'},
        {'text': 'Irritable, frustrated', 'dosha': 'Pitta'},
        {'text': 'Calm but may withdraw', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your preferred climate is...',
      'options': [
        {'text': 'Warm and moist', 'dosha': 'Vata'},
        {'text': 'Cooler or moderate', 'dosha': 'Pitta'},
        {'text': 'Warm and dry', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your appetite is usually...',
      'options': [
        {'text': 'Variable, may skip meals', 'dosha': 'Vata'},
        {'text': 'Strong and regular', 'dosha': 'Pitta'},
        {'text': 'Slow and steady', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your memory is...',
      'options': [
        {'text': 'Quick but forgetful', 'dosha': 'Vata'},
        {'text': 'Sharp and focused', 'dosha': 'Pitta'},
        {'text': 'Slow to learn but remembers long-term', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your typical mood is...',
      'options': [
        {'text': 'Cheerful but anxious', 'dosha': 'Vata'},
        {'text': 'Confident and intense', 'dosha': 'Pitta'},
        {'text': 'Calm, loving, sometimes sluggish', 'dosha': 'Kapha'},
      ],
    },
    {
      'question': 'Your metabolism is...',
      'options': [
        {'text': 'Fast but irregular', 'dosha': 'Vata'},
        {'text': 'Strong and efficient', 'dosha': 'Pitta'},
        {'text': 'Slow, gains weight easily', 'dosha': 'Kapha'},
      ],
    },
  ];

  void answerQuestion(String dosha) {
    scores[dosha] = scores[dosha]! + 1;

    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
      } else {
        String dominantDosha = scores.entries
            .reduce((a, b) => a.value >= b.value ? a : b)
            .key;

        if (widget.onDoshaSelected != null) {
          widget.onDoshaSelected!(dominantDosha);
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DoshaResultPage(
              scores: scores,
              dominantDosha: dominantDosha,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final q = questions[currentQuestion];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Dosha Quiz'),
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
              backgroundColor: Colors.brown.shade200,
              color: colorScheme.primary,
              minHeight: 6,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 20),
            Text(
              'Question ${currentQuestion + 1} of ${questions.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              q['question'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            ...List.generate(
              q['options'].length,
                  (index) {
                final option = q['options'][index];
                return Card(
                  color: colorScheme.surface,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(option['text']),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => answerQuestion(option['dosha']),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class DoshaResultPage extends StatelessWidget {
  final Map<String, int> scores;
  final String dominantDosha;

  const DoshaResultPage({
    super.key,
    required this.scores,
    required this.dominantDosha,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    String description = '';
    if (dominantDosha == 'Vata') {
      description =
      'Creative, lively, imaginative but may feel anxious.\n'
          'Thin build, dry skin, quick energy bursts.\n'
          'Eat warm foods, avoid raw/cold foods.\n'
          'Do yoga, gentle walks, keep routine.';
    } else if (dominantDosha == 'Pitta') {
      description =
      'Focused, ambitious, competitive.\n'
          'Medium build, warm body, strong digestion.\n'
          'Eat cooling foods, avoid spicy/fried foods.\n'
          'Try swimming or meditation to stay calm.';
    } else {
      description =
      'Calm, patient, steady but may be slow.\n'
          'Broad build, oily skin, deep sleep.\n'
          'Eat light, warm foods, avoid oily/sugary meals.\n'
          'Do energetic activities daily.';
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Dosha Analysis'),
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 3,
          color: colorScheme.surface,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🌟 Your Dominant Dosha: $dominantDosha',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  description,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
                const SizedBox(height: 30),
                const Text(
                  '📊 Detailed Scores:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                Text('Vata: ${scores['Vata']}'),
                Text('Pitta: ${scores['Pitta']}'),
                Text('Kapha: ${scores['Kapha']}'),
                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.home),
                    label: const Text('Back to Home'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
