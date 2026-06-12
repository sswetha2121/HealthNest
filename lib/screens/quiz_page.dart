import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int score = 0;
  bool answered = false;
  String selectedAnswer = '';

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Which herb is best known for boosting immunity?',
      'options': ['Tulsi', 'Mint', 'Rosemary', 'Basil'],
      'answer': 'Tulsi',
      'explanation':
      'Tulsi (Holy Basil) has strong antimicrobial and anti-inflammatory properties, supporting the immune system naturally.'
    },
    {
      'question': 'What is the best natural drink for detox?',
      'options': ['Lemon Water', 'Soda', 'Coffee', 'Tea'],
      'answer': 'Lemon Water',
      'explanation':
      'Lemon water aids digestion, boosts vitamin C intake, and helps the liver flush out toxins.'
    },
    {
      'question': 'Which time of day is ideal for meditation?',
      'options': ['Morning', 'Noon', 'Evening', 'Night'],
      'answer': 'Morning',
      'explanation':
      'Morning meditation sets a calm tone for the day, improves focus, and enhances mood stability.'
    },
    {
      'question': 'Which Ayurvedic dosha is related to movement and air?',
      'options': ['Pitta', 'Kapha', 'Vata', 'Agni'],
      'answer': 'Vata',
      'explanation':
      'Vata governs movement, breathing, and the nervous system. It represents the air and space elements in Ayurveda.'
    },
    {
      'question': 'Which fruit is best for hydration during summer?',
      'options': ['Watermelon', 'Banana', 'Apple', 'Pineapple'],
      'answer': 'Watermelon',
      'explanation':
      'Watermelon has over 90% water content and is rich in electrolytes — perfect for keeping the body cool and hydrated.'
    },
    {
      'question': 'How much water should an average adult drink daily?',
      'options': ['1 litre', '2–3 litres', '4–5 litres', 'Depends on thirst only'],
      'answer': '2–3 litres',
      'explanation':
      'On average, adults need about 2–3 litres of water daily to maintain hydration and support metabolism. Exact needs vary with climate and activity level.'
    },
    {
      'question': 'Which vitamin is primarily obtained from sunlight?',
      'options': ['Vitamin A', 'Vitamin B12', 'Vitamin D', 'Vitamin C'],
      'answer': 'Vitamin D',
      'explanation':
      'Vitamin D, also known as the “sunshine vitamin,” is synthesized in the skin when exposed to sunlight and supports bone and immune health.'
    },
    {
      'question': 'Which Ayurvedic term refers to the digestive fire in the body?',
      'options': ['Agni', 'Prana', 'Vata', 'Ojas'],
      'answer': 'Agni',
      'explanation':
      'Agni represents the body’s metabolic and digestive fire in Ayurveda. Balanced Agni ensures good digestion and immunity.'
    },
    {
      'question': 'Which food is best eaten in the morning according to Ayurveda?',
      'options': ['Fruits', 'Fried Snacks', 'Heavy Curry', 'Leftovers'],
      'answer': 'Fruits',
      'explanation':
      'Fruits are light, easy to digest, and provide natural sugars and hydration—ideal for breaking the night’s fast.'
    },
    {
      'question': 'Which breathing technique helps reduce anxiety instantly?',
      'options': ['Kapalabhati', 'Bhastrika', 'Box Breathing', 'Ujjayi'],
      'answer': 'Box Breathing',
      'explanation':
      'Box Breathing (inhale–hold–exhale–hold, each for 4 seconds) calms the nervous system and is often used in mindfulness training.'
    },
    {
      'question': 'Which oil is commonly used in Ayurvedic head massage?',
      'options': ['Coconut Oil', 'Sesame Oil', 'Olive Oil', 'Mustard Oil'],
      'answer': 'Sesame Oil',
      'explanation':
      'Warm sesame oil is used in Ayurvedic “Shiro Abhyanga” for its nourishing and calming effects on the mind and scalp.'
    },
    {
      'question': 'What is a healthy way to begin the day according to Ayurveda?',
      'options': [
        'Drinking warm water',
        'Skipping breakfast',
        'Drinking coffee first',
        'Checking phone notifications'
      ],
      'answer': 'Drinking warm water',
      'explanation':
      'Warm water with lemon or plain helps flush toxins (Ama), wakes up digestion, and improves metabolism early in the morning.'
    },
    {
      'question': 'Which spice improves both digestion and immunity?',
      'options': ['Turmeric', 'Cumin', 'Pepper', 'Clove'],
      'answer': 'Turmeric',
      'explanation':
      'Curcumin in turmeric has strong anti-inflammatory, antimicrobial, and antioxidant properties that support digestion and immune health.'
    },
    {
      'question': 'Which activity best improves mental well-being?',
      'options': ['Watching TV', 'Scrolling social media', 'Meditation', 'Sleeping late'],
      'answer': 'Meditation',
      'explanation':
      'Even 10 minutes of meditation daily reduces cortisol, enhances focus, and promotes emotional balance.'
    },
    {
      'question': 'How many hours of sleep are recommended for most adults?',
      'options': ['4–5 hours', '6–8 hours', '8–10 hours', 'More than 10 hours'],
      'answer': '6–8 hours',
      'explanation':
      'Quality sleep of 6–8 hours is essential for brain recovery, hormone balance, and mental clarity.'
    },
    {
      'question': 'What should you avoid doing right after a meal?',
      'options': ['Taking a walk', 'Drinking water', 'Lying down immediately', 'Meditating'],
      'answer': 'Lying down immediately',
      'explanation':
      'Lying down right after eating can cause acidity or indigestion. A light walk aids digestion instead.'
    },
    {
      'question': 'Which posture is ideal for meditation?',
      'options': ['Lying down flat', 'Sitting cross-legged with straight spine', 'Standing upright', 'Leaning back on a chair'],
      'answer': 'Sitting cross-legged with straight spine',
      'explanation':
      'A straight spine ensures proper energy flow (Prana) and alertness during meditation.'
    },
    {
      'question': 'Which fruit is rich in natural iron?',
      'options': ['Apple', 'Pomegranate', 'Banana', 'Mango'],
      'answer': 'Pomegranate',
      'explanation':
      'Pomegranates are rich in iron and antioxidants, supporting blood formation and heart health.'
    },
    {
      'question': 'How can you naturally boost serotonin (the happiness hormone)?',
      'options': ['Getting sunlight', 'Eating junk food', 'Skipping sleep', 'Avoiding people'],
      'answer': 'Getting sunlight',
      'explanation':
      'Natural light boosts serotonin production, improving mood and reducing anxiety.'
    },
    {
      'question': 'What is the key principle of mindful eating?',
      'options': ['Eating fast', 'Avoiding all carbs', 'Eating slowly with awareness', 'Counting calories strictly'],
      'answer': 'Eating slowly with awareness',
      'explanation':
      'Mindful eating helps recognize hunger cues, improves digestion, and strengthens the connection between body and mind.'
    },
  ];

  void checkAnswer(String selected) {
    if (answered) return;

    setState(() {
      selectedAnswer = selected;
      answered = true;
      if (selected == questions[currentIndex]['answer']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        answered = false;
        selectedAnswer = '';
      });
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text(
          'Quiz Completed 🎯',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Your Score: $score / ${questions.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              score >= 4
                  ? 'Excellent! You’re building great wellness knowledge 🌿'
                  : 'Keep learning! Every answer improves your awareness 💫',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                score = 0;
                currentIndex = 0;
                answered = false;
                selectedAnswer = '';
              });
            },
            child: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[currentIndex];
    final progress = (currentIndex + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wellness Learning Quiz'),
        backgroundColor: Colors.teal.shade600,
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.teal.shade50,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 📊 Progress bar
            LinearProgressIndicator(
              value: progress,
              color: Colors.teal.shade700,
              backgroundColor: Colors.teal.shade100,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 30),

            // 🧘 Question box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                q['question'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 🌿 Options
            ...q['options'].map<Widget>((opt) {
              bool isCorrect = opt == q['answer'];
              bool isSelected = opt == selectedAnswer;

              Color getColor() {
                if (!answered) return Colors.teal.shade100;
                if (isSelected && isCorrect) return Colors.teal.shade400;
                if (isSelected && !isCorrect) return Colors.red.shade300;
                if (isCorrect) return Colors.teal.shade300;
                return Colors.teal.shade100;
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: getColor(),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 1,
                  ),
                  onPressed: () => checkAnswer(opt),
                  child: Text(
                    opt,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 20),

            // 📘 Explanation
            if (answered)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  q['explanation'],
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ),

            const Spacer(),

            // 🌟 Next or Finish Button
            if (answered)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade700,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: nextQuestion,
                child: Text(
                  currentIndex == questions.length - 1 ? 'Finish Quiz' : 'Next Question',
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),

            const SizedBox(height: 10),
            Text(
              'Question ${currentIndex + 1} of ${questions.length}',
              style: TextStyle(color: Colors.teal.shade800, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
