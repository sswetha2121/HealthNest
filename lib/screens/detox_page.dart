import 'package:flutter/material.dart';

class DetoxPage extends StatefulWidget {
  const DetoxPage({super.key});

  @override
  State<DetoxPage> createState() => _DetoxPageState();
}

class _DetoxPageState extends State<DetoxPage> {
  final List<Map<String, String>> detoxPlans = const [
    // Morning - 20 drinks
    {'drink': 'Lemon water', 'schedule': 'Morning', 'benefit': 'Cleanses liver'},
    {'drink': 'Warm ginger water', 'schedule': 'Morning', 'benefit': 'Boosts digestion and metabolism'},
    {'drink': 'Green tea', 'schedule': 'Morning', 'benefit': 'Rich in antioxidants, detoxifies body'},
    {'drink': 'Aloe vera juice', 'schedule': 'Morning', 'benefit': 'Purifies blood and aids digestion'},
    {'drink': 'Beetroot juice', 'schedule': 'Morning', 'benefit': 'Detoxifies liver and blood'},
    {'drink': 'Carrot juice', 'schedule': 'Morning', 'benefit': 'Supports liver and vision health'},
    {'drink': 'Apple cider vinegar water', 'schedule': 'Morning', 'benefit': 'Balances pH and aids digestion'},
    {'drink': 'Turmeric water', 'schedule': 'Morning', 'benefit': 'Anti-inflammatory and liver support'},
    {'drink': 'Pineapple juice', 'schedule': 'Morning', 'benefit': 'Boosts immunity and detoxifies'},
    {'drink': 'Coconut water', 'schedule': 'Morning', 'benefit': 'Hydrates and detoxifies naturally'},
    {'drink': 'Spinach smoothie', 'schedule': 'Morning', 'benefit': 'Rich in antioxidants and detoxifying'},
    {'drink': 'Parsley water', 'schedule': 'Morning', 'benefit': 'Supports kidney and liver detox'},
    {'drink': 'Pomegranate juice', 'schedule': 'Morning', 'benefit': 'Cleanses blood and supports heart'},
    {'drink': 'Celery juice', 'schedule': 'Morning', 'benefit': 'Boosts liver and kidney detox'},
    {'drink': 'Wheatgrass shot', 'schedule': 'Morning', 'benefit': 'Purifies blood and increases energy'},
    {'drink': 'Blueberry smoothie', 'schedule': 'Morning', 'benefit': 'Rich in antioxidants and anti-aging'},
    {'drink': 'Moringa juice', 'schedule': 'Morning', 'benefit': 'Detoxifies and improves immunity'},
    {'drink': 'Cucumber & mint water', 'schedule': 'Morning', 'benefit': 'Hydrating and freshens breath'},
    {'drink': 'Lime water', 'schedule': 'Morning', 'benefit': 'Boosts digestion and flushes toxins'},
    {'drink': 'Ginger-carrot smoothie', 'schedule': 'Morning', 'benefit': 'Supports liver and digestion'},
    {'drink': 'Cinnamon water', 'schedule': 'Morning', 'benefit': 'Regulates blood sugar and metabolism'},
    {'drink': 'Honey-lime water', 'schedule': 'Morning', 'benefit': 'Cleanses liver and supports fat metabolism'},
    {'drink': 'Fennel seed water', 'schedule': 'Morning', 'benefit': 'Aids digestion and reduces bloating'},
    {'drink': 'Jeera (cumin) water', 'schedule': 'Morning', 'benefit': 'Improves digestion and detoxifies'},
    {'drink': 'Ajwain (carom seed) water', 'schedule': 'Morning', 'benefit': 'Boosts metabolism and relieves acidity'},
    {'drink': 'Tulsi tea', 'schedule': 'Morning', 'benefit': 'Strengthens immunity and clears toxins'},
    {'drink': 'Lemon-ginger-honey tea', 'schedule': 'Morning', 'benefit': 'Cleanses liver and boosts energy'},
    {'drink': 'Coriander seed water', 'schedule': 'Morning', 'benefit': 'Cools body and supports digestion'},
    {'drink': 'Amla (gooseberry) juice', 'schedule': 'Morning', 'benefit': 'Rich in Vitamin C and detoxifying'},
    {'drink': 'Detox green smoothie', 'schedule': 'Morning', 'benefit': 'Flushes toxins and provides nutrients'},
    {'drink': 'Papaya juice', 'schedule': 'Morning', 'benefit': 'Aids digestion and cleanses stomach'},
    {'drink': 'Orange-carrot juice', 'schedule': 'Morning', 'benefit': 'Boosts Vitamin C and cleanses blood'},
    {'drink': 'Mint-cilantro detox water', 'schedule': 'Morning', 'benefit': 'Detoxifies and cools the body'},
    {'drink': 'Triphala water', 'schedule': 'Morning', 'benefit': 'Flushes toxins and supports digestion'},
    {'drink': 'Fenugreek seed water', 'schedule': 'Morning', 'benefit': 'Controls blood sugar and detoxifies liver'},
    {'drink': 'Ash gourd juice', 'schedule': 'Morning', 'benefit': 'Cools and cleanses the digestive tract'},
    {'drink': 'Ginger-lemon shot', 'schedule': 'Morning', 'benefit': 'Boosts metabolism and immunity'},
    {'drink': 'Turmeric-ginger tonic', 'schedule': 'Morning', 'benefit': 'Anti-inflammatory and liver support'},
    {'drink': 'Coconut-lime drink', 'schedule': 'Morning', 'benefit': 'Hydrates and alkalizes the body'},
    {'drink': 'Green apple-celery juice', 'schedule': 'Morning', 'benefit': 'Supports kidney detox and metabolism'},
    {'drink': 'Chia seed detox water', 'schedule': 'Morning', 'benefit': 'Boosts hydration and gut health'},
    {'drink': 'Neem water', 'schedule': 'Morning', 'benefit': 'Purifies blood and removes toxins'},
    {'drink': 'Curry leaf water', 'schedule': 'Morning', 'benefit': 'Improves digestion and controls cholesterol'},
    {'drink': 'Basil seed lemon drink', 'schedule': 'Morning', 'benefit': 'Hydrates and cools body heat'},
    {'drink': 'Grapefruit juice', 'schedule': 'Morning', 'benefit': 'Flushes out toxins and boosts metabolism'},
    {'drink': 'Barley water', 'schedule': 'Morning', 'benefit': 'Cleanses urinary system and aids detox'},
    {'drink': 'Watermelon juice', 'schedule': 'Morning', 'benefit': 'Hydrating and cooling for the system'},
    {'drink': 'Cucumber-ginger juice', 'schedule': 'Morning', 'benefit': 'Reduces bloating and cools digestion'},
    {'drink': 'Lemon-cucumber detox water', 'schedule': 'Morning', 'benefit': 'Alkalizes and hydrates the body'},
    {'drink': 'Mulethi (licorice) tea', 'schedule': 'Morning', 'benefit': 'Soothes digestion and throat health'},


    // Afternoon - 20 drinks
    {'drink': 'Cucumber juice', 'schedule': 'Afternoon', 'benefit': 'Supports kidney'},
    {'drink': 'Mint water', 'schedule': 'Afternoon', 'benefit': 'Soothes stomach and refreshes'},
    {'drink': 'Watermelon juice', 'schedule': 'Afternoon', 'benefit': 'Hydrating and flushes toxins'},
    {'drink': 'Papaya smoothie', 'schedule': 'Afternoon', 'benefit': 'Aids digestion and detoxifies'},
    {'drink': 'Coconut & pineapple water', 'schedule': 'Afternoon', 'benefit': 'Hydrates and detoxifies'},
    {'drink': 'Green apple juice', 'schedule': 'Afternoon', 'benefit': 'Supports liver detoxification'},
    {'drink': 'Carrot-celery juice', 'schedule': 'Afternoon', 'benefit': 'Cleanses blood and boosts immunity'},
    {'drink': 'Cucumber-lemon water', 'schedule': 'Afternoon', 'benefit': 'Refreshing and detoxifying'},
    {'drink': 'Berry smoothie', 'schedule': 'Afternoon', 'benefit': 'Rich in antioxidants and vitamins'},
    {'drink': 'Aloe-cucumber juice', 'schedule': 'Afternoon', 'benefit': 'Detoxifies and hydrates'},
    {'drink': 'Orange & carrot juice', 'schedule': 'Afternoon', 'benefit': 'Supports liver and skin health'},
    {'drink': 'Herbal mint tea', 'schedule': 'Afternoon', 'benefit': 'Refreshes and soothes digestion'},
    {'drink': 'Spinach-cucumber smoothie', 'schedule': 'Afternoon', 'benefit': 'Detoxifies and energizes'},
    {'drink': 'Lemon & ginger water', 'schedule': 'Afternoon', 'benefit': 'Aids digestion and metabolism'},
    {'drink': 'Pineapple-mint juice', 'schedule': 'Afternoon', 'benefit': 'Hydrating and detoxifying'},
    {'drink': 'Cucumber & ginger water', 'schedule': 'Afternoon', 'benefit': 'Supports kidney and liver'},
    {'drink': 'Watermelon & mint smoothie', 'schedule': 'Afternoon', 'benefit': 'Flushes toxins and cools body'},
    {'drink': 'Carrot-beet juice', 'schedule': 'Afternoon', 'benefit': 'Cleanses liver and improves skin'},
    {'drink': 'Green smoothie', 'schedule': 'Afternoon', 'benefit': 'Rich in nutrients and detoxifying'},
    {'drink': 'Aloe-lime juice', 'schedule': 'Afternoon', 'benefit': 'Hydrating and blood cleansing'},
    {'drink': 'Buttermilk with cumin', 'schedule': 'Afternoon', 'benefit': 'Cools the body and aids digestion'},
    {'drink': 'Lemon-coconut cooler', 'schedule': 'Afternoon', 'benefit': 'Rehydrates and balances electrolytes'},
    {'drink': 'Rose sherbet', 'schedule': 'Afternoon', 'benefit': 'Cools Pitta and refreshes the mind'},
    {'drink': 'Tender coconut water', 'schedule': 'Afternoon', 'benefit': 'Hydrates and balances body salts'},
    {'drink': 'Fennel seed water', 'schedule': 'Afternoon', 'benefit': 'Improves digestion and refreshes breath'},
    {'drink': 'Coriander-mint cooler', 'schedule': 'Afternoon', 'benefit': 'Cools body heat and supports liver'},
    {'drink': 'Sweet lime juice', 'schedule': 'Afternoon', 'benefit': 'Hydrates and promotes detoxification'},
    {'drink': 'Cucumber-basil cooler', 'schedule': 'Afternoon', 'benefit': 'Cools and reduces internal heat'},
    {'drink': 'Apple-mint juice', 'schedule': 'Afternoon', 'benefit': 'Refreshes and soothes digestion'},
    {'drink': 'Coconut rose drink', 'schedule': 'Afternoon', 'benefit': 'Hydrating and soothing for the heart'},
    {'drink': 'Sattu drink (roasted gram)', 'schedule': 'Afternoon', 'benefit': 'Energizes and cools the system'},
    {'drink': 'Lemon-basil water', 'schedule': 'Afternoon', 'benefit': 'Cleanses and refreshes body and mind'},
    {'drink': 'Cucumber-celery juice', 'schedule': 'Afternoon', 'benefit': 'Detoxifies and hydrates naturally'},
    {'drink': 'Amla-mint drink', 'schedule': 'Afternoon', 'benefit': 'Boosts vitamin C and refreshes body'},
    {'drink': 'Coconut-lime refresher', 'schedule': 'Afternoon', 'benefit': 'Balances pH and cools body heat'},
    {'drink': 'Herbal coriander tea', 'schedule': 'Afternoon', 'benefit': 'Cools internal heat and aids digestion'},
    {'drink': 'Lemongrass tea', 'schedule': 'Afternoon', 'benefit': 'Refreshes mind and supports metabolism'},
    {'drink': 'Chia seed lemonade', 'schedule': 'Afternoon', 'benefit': 'Hydrating and cooling with fiber'},
    {'drink': 'Coconut-mint smoothie', 'schedule': 'Afternoon', 'benefit': 'Hydrates and soothes digestion'},
    {'drink': 'Grape juice', 'schedule': 'Afternoon', 'benefit': 'Cools liver and purifies blood'},
    {'drink': 'Mint-lime cooler', 'schedule': 'Afternoon', 'benefit': 'Relieves heat and refreshes instantly'},
    {'drink': 'Cucumber-apple juice', 'schedule': 'Afternoon', 'benefit': 'Hydrating and revitalizing drink'},
    {'drink': 'Coconut-banana shake', 'schedule': 'Afternoon', 'benefit': 'Replenishes energy and hydrates'},
    {'drink': 'Aloe-mint drink', 'schedule': 'Afternoon', 'benefit': 'Cools the body and aids digestion'},
    {'drink': 'Watermelon-basil cooler', 'schedule': 'Afternoon', 'benefit': 'Soothes internal heat and thirst'},
    {'drink': 'Tulsi-lemon tea', 'schedule': 'Afternoon', 'benefit': 'Relieves stress and supports detox'},
    {'drink': 'Jasmine tea', 'schedule': 'Afternoon', 'benefit': 'Calms the mind and refreshes the senses'},
    {'drink': 'Coconut water with chia', 'schedule': 'Afternoon', 'benefit': 'Hydrates and balances electrolytes'},
    {'drink': 'Cooling herbal infusion', 'schedule': 'Afternoon', 'benefit': 'Cools Pitta and hydrates deeply'},
    {'drink': 'Rose-lime drink', 'schedule': 'Afternoon', 'benefit': 'Balances heat and uplifts mood'},


    // Evening - 20 drinks
    {'drink': 'Dandelion tea', 'schedule': 'Evening', 'benefit': 'Detoxifies liver and kidneys'},
    {'drink': 'Chamomile tea', 'schedule': 'Evening', 'benefit': 'Soothes digestion and detoxifies gently'},
    {'drink': 'Ginger-lemon tea', 'schedule': 'Evening', 'benefit': 'Detoxifies and aids digestion'},
    {'drink': 'Peppermint tea', 'schedule': 'Evening', 'benefit': 'Calms stomach and reduces bloating'},
    {'drink': 'Green tea with mint', 'schedule': 'Evening', 'benefit': 'Rich in antioxidants and relaxes body'},
    {'drink': 'Hibiscus tea', 'schedule': 'Evening', 'benefit': 'Detoxifies and lowers blood pressure'},
    {'drink': 'Lavender tea', 'schedule': 'Evening', 'benefit': 'Relaxes mind and supports detox'},
    {'drink': 'Turmeric-ginger tea', 'schedule': 'Evening', 'benefit': 'Anti-inflammatory and liver support'},
    {'drink': 'Rosehip tea', 'schedule': 'Evening', 'benefit': 'Rich in vitamin C and detoxifying'},
    {'drink': 'Cinnamon tea', 'schedule': 'Evening', 'benefit': 'Supports digestion and metabolism'},
    {'drink': 'Chamomile & mint tea', 'schedule': 'Evening', 'benefit': 'Relaxes body and cleanses gently'},
    {'drink': 'Lemon-basil tea', 'schedule': 'Evening', 'benefit': 'Flushes toxins and aids digestion'},
    {'drink': 'Fennel tea', 'schedule': 'Evening', 'benefit': 'Aids digestion and detoxifies naturally'},
    {'drink': 'Licorice root tea', 'schedule': 'Evening', 'benefit': 'Supports liver health and detox'},
    {'drink': 'Green tea & lemon', 'schedule': 'Evening', 'benefit': 'Antioxidant rich and detoxifying'},
    {'drink': 'Ginger-mint tea', 'schedule': 'Evening', 'benefit': 'Soothes stomach and boosts metabolism'},
    {'drink': 'Apple-cinnamon tea', 'schedule': 'Evening', 'benefit': 'Detoxifying and comforting'},
    {'drink': 'Tulsi tea', 'schedule': 'Evening', 'benefit': 'Purifies blood and relieves stress'},
    {'drink': 'Chamomile-lavender tea', 'schedule': 'Evening', 'benefit': 'Calms mind and detoxifies gently'},
    {'drink': 'Hibiscus & rose tea', 'schedule': 'Evening', 'benefit': 'Flushes toxins and relaxes body'},
    {'drink': 'Golden milk (turmeric latte)', 'schedule': 'Evening', 'benefit': 'Boosts immunity and calms nerves'},
    {'drink': 'Cardamom milk', 'schedule': 'Evening', 'benefit': 'Aids digestion and promotes deep sleep'},
    {'drink': 'Nutmeg milk', 'schedule': 'Evening', 'benefit': 'Relaxes muscles and supports restful sleep'},
    {'drink': 'Warm almond milk', 'schedule': 'Evening', 'benefit': 'Nourishes body and soothes mind'},
    {'drink': 'Ashwagandha milk', 'schedule': 'Evening', 'benefit': 'Reduces stress and improves sleep quality'},
    {'drink': 'Saffron milk', 'schedule': 'Evening', 'benefit': 'Relieves anxiety and uplifts mood'},
    {'drink': 'Coriander tea', 'schedule': 'Evening', 'benefit': 'Cools body and aids digestion'},
    {'drink': 'Lemon balm tea', 'schedule': 'Evening', 'benefit': 'Calms mind and supports relaxation'},
    {'drink': 'Ginger-cardamom tea', 'schedule': 'Evening', 'benefit': 'Soothes digestion and warms the body'},
    {'drink': 'Valerian root tea', 'schedule': 'Evening', 'benefit': 'Promotes sound sleep and reduces anxiety'},
    {'drink': 'Cinnamon-clove tea', 'schedule': 'Evening', 'benefit': 'Supports metabolism and clears toxins'},
    {'drink': 'Tulsi-ginger tea', 'schedule': 'Evening', 'benefit': 'Relieves stress and clears respiratory system'},
    {'drink': 'Peppermint-lavender infusion', 'schedule': 'Evening', 'benefit': 'Relaxes body and mind before bed'},
    {'drink': 'Lemongrass-ginger tea', 'schedule': 'Evening', 'benefit': 'Eases digestion and calms nerves'},
    {'drink': 'Rose-chamomile tea', 'schedule': 'Evening', 'benefit': 'Balances emotions and promotes relaxation'},
    {'drink': 'Cinnamon-honey water', 'schedule': 'Evening', 'benefit': 'Regulates sugar and supports sleep'},
    {'drink': 'Warm cumin water', 'schedule': 'Evening', 'benefit': 'Improves digestion and reduces bloating'},
    {'drink': 'Triphala tea', 'schedule': 'Evening', 'benefit': 'Detoxifies liver and promotes gut health'},
    {'drink': 'Licorice-cinnamon tea', 'schedule': 'Evening', 'benefit': 'Supports throat and liver detox'},
    {'drink': 'Tulsi-rose infusion', 'schedule': 'Evening', 'benefit': 'Relieves mental fatigue and stress'},
    {'drink': 'Warm fennel water', 'schedule': 'Evening', 'benefit': 'Relaxes stomach and aids digestion'},
    {'drink': 'Cardamom-saffron milk', 'schedule': 'Evening', 'benefit': 'Promotes calmness and good sleep'},
    {'drink': 'Coconut milk with cinnamon', 'schedule': 'Evening', 'benefit': 'Soothes nerves and aids sleep'},
    {'drink': 'Ginger-honey tea', 'schedule': 'Evening', 'benefit': 'Supports immunity and digestion'},
    {'drink': 'Chamomile-rose tea', 'schedule': 'Evening', 'benefit': 'Relieves anxiety and supports detox'},
    {'drink': 'Warm lemon water with honey', 'schedule': 'Evening', 'benefit': 'Cleanses liver and soothes digestion'},
    {'drink': 'Cinnamon-mint tea', 'schedule': 'Evening', 'benefit': 'Improves metabolism and relaxes muscles'},
    {'drink': 'Tulsi-cinnamon tea', 'schedule': 'Evening', 'benefit': 'Calms nerves and improves breathing'},
    {'drink': 'Sage-lavender tea', 'schedule': 'Evening', 'benefit': 'Balances mood and prepares body for rest'},
    {'drink': 'Warm turmeric-honey milk', 'schedule': 'Evening', 'benefit': 'Anti-inflammatory and soothing for sleep'},

  ];


  String selectedSchedule = 'All';

  @override
  Widget build(BuildContext context) {
    // Filter plans based on selected schedule
    List<Map<String, String>> filteredPlans = selectedSchedule == 'All'
        ? detoxPlans
        : detoxPlans.where((plan) => plan['schedule'] == selectedSchedule).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detox Drinks'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButton<String>(
              value: selectedSchedule,
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All')),
                DropdownMenuItem(value: 'Morning', child: Text('Morning')),
                DropdownMenuItem(value: 'Afternoon', child: Text('Afternoon')),
                DropdownMenuItem(value: 'Evening', child: Text('Evening')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedSchedule = value!;
                });
              },
            ),
          ),
          Expanded(
            child: ListView(
              children: filteredPlans.map((plan) {
                return Card(
                  child: ExpansionTile(
                    title: Text(plan['drink']!),
                    children: [
                      ListTile(
                        title: Text('Schedule: ${plan['schedule']}'),
                        subtitle: Text('Benefits: ${plan['benefit']}'),
                      )
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
