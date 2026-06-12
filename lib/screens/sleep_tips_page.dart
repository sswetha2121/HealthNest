import 'package:flutter/material.dart';

class SleepTipsPage extends StatefulWidget {
  const SleepTipsPage({super.key});

  @override
  State<SleepTipsPage> createState() => _SleepTipsPageState();
}

class _SleepTipsPageState extends State<SleepTipsPage> {
  // 🌿 Your full 100+ sleep tips data
  final List<Map<String, String>> allSleepTips = const [
    {
      'tip': 'Drink warm water in the morning',
      'benefit': 'Boosts metabolism and detoxification',
      'type': 'Hydration',
      'duration': 'Daily'
    },
    {
      'tip': 'Morning sunlight exposure',
      'benefit': 'Improves circadian rhythm and Vitamin D',
      'type': 'Lifestyle',
      'duration': '15 min'
    },
    {
      'tip': 'Practice deep breathing',
      'benefit': 'Reduces stress and improves focus',
      'type': 'Mindfulness',
      'duration': '5 min'
    },
    {
      'tip': 'Use lavender essential oil',
      'benefit': 'Promotes calmness and relaxation',
      'type': 'Aromatherapy',
      'duration': '10 min'
    },
    {
      'tip': 'Read a book before bed',
      'benefit': 'Relaxes the mind and improves sleep onset',
      'type': 'Mindfulness',
      'duration': '20 min'
    },
    {
      'tip': 'Avoid caffeine after 5 PM',
      'benefit': 'Prevents restlessness and poor sleep',
      'type': 'Diet',
      'duration': 'Evening'
    },
    {
      'tip': 'Maintain consistent sleep schedule',
      'benefit': 'Regulates body clock',
      'type': 'Lifestyle',
      'duration': 'Daily'
    },
    {
      'tip': 'Take short nature walks',
      'benefit': 'Boosts mood and relieves anxiety',
      'type': 'Exercise',
      'duration': '20 min'
    },
    {
      'tip': 'Stay hydrated throughout the day',
      'benefit': 'Improves energy and concentration',
      'type': 'Hydration',
      'duration': 'Whole day'
    },
    {
      'tip': 'Use blue light filter on devices',
      'benefit': 'Protects eyes and enhances sleep',
      'type': 'Lifestyle',
      'duration': 'Evening'
    },
    {
      'tip': 'Eat light dinner',
      'benefit': 'Improves digestion and sleep quality',
      'type': 'Diet',
      'duration': '2 hrs before bed'
    },
    {
      'tip': 'Use calming music at bedtime',
      'benefit': 'Soothes nerves and slows heart rate',
      'type': 'Relaxation',
      'duration': '15 min'
    },
    {
      'tip': 'Aromatherapy bath',
      'benefit': 'Reduces tension and muscle stiffness',
      'type': 'Aromatherapy',
      'duration': '20 min'
    },
    {
      'tip': 'Do gentle yoga stretches',
      'benefit': 'Improves flexibility and blood flow',
      'type': 'Exercise',
      'duration': '15 min'
    },
    {
      'tip': 'Eat fresh fruits daily',
      'benefit': 'Enhances immunity and skin health',
      'type': 'Diet',
      'duration': 'Daily'
    },
    {
      'tip': 'Limit sugar intake',
      'benefit': 'Balances energy and mood',
      'type': 'Diet',
      'duration': 'Daily'
    },
    {
      'tip': 'Sleep in a dark room',
      'benefit': 'Boosts melatonin and deep rest',
      'type': 'Environment',
      'duration': 'Whole night'
    },
    {
      'tip': 'Do gratitude journaling',
      'benefit': 'Increases positivity and calmness',
      'type': 'Mindfulness',
      'duration': '10 min'
    },
    {
      'tip': 'Avoid heavy screens in morning',
      'benefit': 'Improves focus and peace of mind',
      'type': 'Lifestyle',
      'duration': 'Morning'
    },
    {
      'tip': 'Massage feet before sleep',
      'benefit': 'Improves circulation and relaxation',
      'type': 'Relaxation',
      'duration': '10 min'
    },
    {
      'tip': 'Use room plants like snake plant',
      'benefit': 'Purifies air and reduces stress',
      'type': 'Environment',
      'duration': 'Whole day'
    },
    {
      'tip': 'Avoid late-night snacking',
      'benefit': 'Supports digestion and weight balance',
      'type': 'Diet',
      'duration': 'Night'
    },
    {
      'tip': 'Drink chamomile tea',
      'benefit': 'Promotes relaxation and sleep',
      'type': 'Diet',
      'duration': 'Evening'
    },
    {
      'tip': 'Take mindful breathing breaks',
      'benefit': 'Calms nervous system',
      'type': 'Mindfulness',
      'duration': '5 min'
    },
    {
      'tip': 'Stretch your body every morning',
      'benefit': 'Boosts blood flow and energy',
      'type': 'Exercise',
      'duration': '5 min'
    },
    {
      'tip': 'Stay away from stress before bed',
      'benefit': 'Prevents overthinking and insomnia',
      'type': 'Lifestyle',
      'duration': '1 hr before bed'
    },
    {
      'tip': 'Eat magnesium-rich foods',
      'benefit': 'Relaxes muscles and nerves',
      'type': 'Diet',
      'duration': 'Daily'
    },
    {
      'tip': 'Keep a cool shower routine',
      'benefit': 'Refreshes body and mind',
      'type': 'Lifestyle',
      'duration': '10 min'
    },
    {
      'tip': 'Spend time in sunlight',
      'benefit': 'Balances hormones and sleep cycle',
      'type': 'Lifestyle',
      'duration': '15 min'
    },
    {
      'tip': 'Avoid heavy exercise before bed',
      'benefit': 'Prevents overstimulation at night',
      'type': 'Exercise',
      'duration': 'Evening'
    },
    {
      'tip': 'Stay consistent with bedtime',
      'benefit': 'Improves sleep pattern',
      'type': 'Lifestyle',
      'duration': 'Daily'
    },
    {
      'tip': 'Listen to ocean or rain sounds',
      'benefit': 'Relaxes the brain and helps deep sleep',
      'type': 'Relaxation',
      'duration': '20 min'
    },
    {
      'tip': 'Keep your workspace tidy',
      'benefit': 'Improves focus and reduces anxiety',
      'type': 'Lifestyle',
      'duration': 'Daily'
    },
    {
      'tip': 'Drink lemon water in morning',
      'benefit': 'Flushes toxins and refreshes body',
      'type': 'Hydration',
      'duration': 'Morning'
    },
    {
      'tip': 'Limit nap time during the day',
      'benefit': 'Improves night sleep',
      'type': 'Lifestyle',
      'duration': '30 min'
    },
    {
      'tip': 'Practice yoga nidra',
      'benefit': 'Deeply relaxes body and mind',
      'type': 'Mindfulness',
      'duration': '20 min'
    },
    {
      'tip': 'Wear comfortable sleep clothes',
      'benefit': 'Improves body comfort during sleep',
      'type': 'Environment',
      'duration': 'Night'
    },
    {
      'tip': 'Avoid alcohol before sleep',
      'benefit': 'Prevents dehydration and sleep disruption',
      'type': 'Diet',
      'duration': 'Night'
    },
    {
      'tip': 'Keep your phone away from bed',
      'benefit': 'Reduces distractions and EMF exposure',
      'type': 'Lifestyle',
      'duration': 'Night'
    },
    {
      'tip': 'Use mild fragrance candles',
      'benefit': 'Relieves anxiety and tension',
      'type': 'Aromatherapy',
      'duration': 'Evening'
    },
    {
      'tip': 'Take breaks during work',
      'benefit': 'Prevents fatigue and burnout',
      'type': 'Lifestyle',
      'duration': 'Every 60 min'
    },
    {
      'tip': 'Practice smiling often',
      'benefit': 'Lowers stress hormones',
      'type': 'Mindfulness',
      'duration': 'Daily'
    },
    {
      'tip': 'Do digital detox on weekends',
      'benefit': 'Refreshes mental energy',
      'type': 'Lifestyle',
      'duration': '2 hrs'
    },
    {
      'tip': 'Avoid processed foods',
      'benefit': 'Improves overall health and digestion',
      'type': 'Diet',
      'duration': 'Daily'
    },
    {
      'tip': 'Spend time with loved ones',
      'benefit': 'Improves happiness and emotional health',
      'type': 'Social',
      'duration': 'Daily'
    },
    {
      'tip': 'Get regular body massage',
      'benefit': 'Enhances circulation and relaxation',
      'type': 'Relaxation',
      'duration': 'Weekly'
    },
    {
      'tip': 'Drink coconut water',
      'benefit': 'Rehydrates and cools the body',
      'type': 'Hydration',
      'duration': 'Afternoon'
    },
    {
      'tip': 'Spend time in silence',
      'benefit': 'Reduces mental clutter',
      'type': 'Mindfulness',
      'duration': '10 min'
    },
    {
      'tip': 'Include leafy greens in diet',
      'benefit': 'Boosts vitamins and minerals',
      'type': 'Diet',
      'duration': 'Daily'
    },
    {
      'tip': 'Use a warm blanket in winter',
      'benefit': 'Improves comfort and sleep',
      'type': 'Environment',
      'duration': 'Night'
    },
    {
      'tip': 'Take mindful showers',
      'benefit': 'Enhances relaxation and presence',
      'type': 'Mindfulness',
      'duration': '10 min'
    },
    {
      'tip': 'Limit social media use',
      'benefit': 'Improves focus and sleep quality',
      'type': 'Lifestyle',
      'duration': '2 hrs'
    },
    {
      'tip': 'Eat slowly and mindfully',
      'benefit': 'Improves digestion',
      'type': 'Diet',
      'duration': 'Each meal'
    },
    {
      'tip': 'Try guided meditation apps',
      'benefit': 'Eases anxiety and improves focus',
      'type': 'Mindfulness',
      'duration': '10 min'
    },
    {
      'tip': 'Keep hydrated skin',
      'benefit': 'Improves skin glow and elasticity',
      'type': 'Skincare',
      'duration': 'Daily'
    },
    {
      'tip': 'Sleep on clean bedsheets',
      'benefit': 'Prevents allergies and promotes comfort',
      'type': 'Environment',
      'duration': 'Weekly'
    },
    {
      'tip': 'Practice positive affirmations',
      'benefit': 'Improves confidence and mindset',
      'type': 'Mindfulness',
      'duration': '5 min'
    },
    {
      'tip': 'Avoid heavy oils at night',
      'benefit': 'Prevents bloating and discomfort',
      'type': 'Diet',
      'duration': 'Night'
    },
    {
      'tip': 'Walk barefoot on grass',
      'benefit': 'Grounds energy and reduces stress',
      'type': 'Lifestyle',
      'duration': '10 min'
    },
    {
      'tip': 'Do shoulder rolls during work',
      'benefit': 'Releases tension',
      'type': 'Exercise',
      'duration': 'Every hour'
    },
    {
      'tip': 'Keep gratitude reminders',
      'benefit': 'Enhances emotional health',
      'type': 'Mindfulness',
      'duration': 'Daily'
    },
    {
      'tip': 'Listen to uplifting music',
      'benefit': 'Elevates mood and reduces anxiety',
      'type': 'Relaxation',
      'duration': '15 min'
    },
    {
      'tip': 'Use herbal pillow spray',
      'benefit': 'Improves sleep onset',
      'type': 'Aromatherapy',
      'duration': 'Night'
    },
    {
      'tip': 'Avoid gossip and negativity',
      'benefit': 'Promotes mental peace',
      'type': 'Lifestyle',
      'duration': 'Daily'
    },
    {
      'tip': 'Stretch your neck gently',
      'benefit': 'Relieves stiffness',
      'type': 'Exercise',
      'duration': '2 min'
    },
    {
      'tip': 'Do mindful walking',
      'benefit': 'Improves awareness and mood',
      'type': 'Mindfulness',
      'duration': '10 min'
    },
    {
      'tip': 'Use dim lights at night',
      'benefit': 'Signals body to relax',
      'type': 'Environment',
      'duration': 'Evening'
    },
    {
      'tip': 'Write your next-day plan',
      'benefit': 'Reduces mental load',
      'type': 'Lifestyle',
      'duration': '10 min'
    },
    {
      'tip': 'Avoid spicy food at night',
      'benefit': 'Prevents acid reflux',
      'type': 'Diet',
      'duration': 'Night'
    },
    {
      'tip': 'Use eye mask for sleep',
      'benefit': 'Blocks light and improves rest',
      'type': 'Environment',
      'duration': 'Whole night'
    },
    {
      'tip': 'Massage scalp with oil weekly',
      'benefit': 'Improves hair growth and relaxation',
      'type': 'Skincare',
      'duration': '30 min'
    },
    {
      'tip': 'Keep a regular meal schedule',
      'benefit': 'Balances digestion and energy',
      'type': 'Diet',
      'duration': 'Daily'
    },
    {
      'tip': 'Do simple gratitude reflections',
      'benefit': 'Promotes calmness and positivity',
      'type': 'Mindfulness',
      'duration': '5 min'
    },
    {
      'tip': 'Take stairs instead of elevator',
      'benefit': 'Improves stamina and heart health',
      'type': 'Exercise',
      'duration': '2 min'
    },
    {
      'tip': 'Drink herbal detox water',
      'benefit': 'Flushes out toxins',
      'type': 'Hydration',
      'duration': 'Daily'
    },
    {
      'tip': 'Use cotton pillow covers',
      'benefit': 'Prevents acne and skin irritation',
      'type': 'Skincare',
      'duration': 'Night'
    },
    {
      'tip': 'Laugh daily',
      'benefit': 'Releases endorphins and reduces stress',
      'type': 'Lifestyle',
      'duration': '5 min'
    },
    {
      'tip': 'Use hand cream before bed',
      'benefit': 'Prevents dryness and cracking',
      'type': 'Skincare',
      'duration': 'Night'
    },
    {
      'tip': 'Wash face with cool water in morning',
      'benefit': 'Energizes and refreshes skin',
      'type': 'Skincare',
      'duration': '2 min'
    },
    {
      'tip': 'Practice self-compassion',
      'benefit': 'Boosts emotional strength',
      'type': 'Mindfulness',
      'duration': 'Daily'
    },
  ];

  List<Map<String, String>> filteredTips = [];
  String selectedType = 'All';
  String searchQuery = '';
  late List<String> allTypes;

  @override
  void initState() {
    super.initState();
    filteredTips = allSleepTips;
    allTypes = ['All', ...{for (var tip in allSleepTips) tip['type']!}];
  }

  void _filterTips(String query) {
    setState(() {
      searchQuery = query;
      _applyFilters();
    });
  }

  void _applyFilters() {
    filteredTips = allSleepTips.where((tip) {
      final matchesQuery = tip['tip']!.toLowerCase().contains(searchQuery.toLowerCase()) ||
          tip['benefit']!.toLowerCase().contains(searchQuery.toLowerCase()) ||
          tip['type']!.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesType = selectedType == 'All' || tip['type'] == selectedType;
      return matchesQuery && matchesType;
    }).toList();
  }

  void _filterByType(String? type) {
    setState(() {
      selectedType = type ?? 'All';
      _applyFilters();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text('💤 Sleep Tips & Wellness'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 🔍 Search bar
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              onChanged: _filterTips,
              decoration: InputDecoration(
                hintText: 'Search tips, benefits, or type...',
                prefixIcon: const Icon(Icons.search, color: Colors.green),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // 🧩 Dropdown for type filtering
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                const Text(
                  "Filter by Type: ",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedType,
                        isExpanded: true,
                        icon: const Icon(Icons.arrow_drop_down),
                        items: allTypes
                            .map((type) =>
                            DropdownMenuItem(value: type, child: Text(type)))
                            .toList(),
                        onChanged: _filterByType,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // 💤 List of tips
          Expanded(
            child: filteredTips.isEmpty
                ? const Center(
                child: Text('No matching tips found 😴',
                    style: TextStyle(fontSize: 16, color: Colors.grey)))
                : ListView.builder(
              itemCount: filteredTips.length,
              itemBuilder: (context, index) {
                final tip = filteredTips[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  color: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    leading: const Icon(Icons.nightlight_round,
                        color: Colors.green),
                    title: Text(
                      tip['tip']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Type: ${tip['type']}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                    children: [
                      ListTile(
                        title: Text(
                          'Benefit: ${tip['benefit']}',
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                      ListTile(
                        title: Text(
                          '⏰ Duration: ${tip['duration']}',
                          style: TextStyle(
                            color: Colors.green.shade800,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
