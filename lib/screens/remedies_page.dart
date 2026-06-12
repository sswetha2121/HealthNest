import 'package:flutter/material.dart';
import '../models/remedy.dart';
import '../models/favorites_manager.dart'; // 🌿 Added for live syncing

class RemediesPage extends StatefulWidget {
  final bool showTelugu;
  const RemediesPage({super.key, required this.showTelugu});

  @override
  State<RemediesPage> createState() => _RemediesPageState();
}

class _RemediesPageState extends State<RemediesPage> {
  final TextEditingController searchController = TextEditingController();
  final FavoritesManager favManager = FavoritesManager(); // Shared instance

  final Set<String> tried = {};
  final Set<String> worked = {};

  bool isTried(String name) => tried.contains(name);
  bool isWorked(String name) => worked.contains(name);

  void markAsTried(String name) {
    setState(() => tried.add(name));
  }

  void markAsWorked(String name) {
    setState(() => worked.add(name));
  }

  // 🌿 Sample Remedies Data
  final List<Remedy> remediesList = [
    Remedy(
      ailmentEn: 'Cough',
      ailmentTe: 'దగ్గు',
      remedies: [
        RemedyDetail(
          name: 'Honey Turmeric Soother',
          benefit: 'Soothes throat and reduces irritation',
          ingredients: ['1 tsp honey', '½ tsp turmeric', '1 cup warm water'],
          steps: ['Mix honey and turmeric.', 'Drink twice daily.'],
          principle: 'Balances Kapha and Vata doshas.',
        ),
        RemedyDetail(
          name: 'Ginger Tea Boost',
          benefit: 'Reduces inflammation and boosts immunity',
          ingredients: ['1 inch ginger', '1 cup water', '1 tsp lemon juice'],
          steps: ['Boil ginger in water.', 'Add lemon juice and drink warm.'],
        ),
        RemedyDetail(
          name: 'Tulsi Kadha',
          benefit: 'Loosens phlegm and clears congestion',
          ingredients: ['5 tulsi leaves', '1 clove', '1 cup water'],
          steps: ['Boil all ingredients.', 'Strain and drink warm.'],
        ),
        RemedyDetail(
          name: 'Black Pepper Honey Mix',
          benefit: 'Relieves throat irritation',
          ingredients: ['1 tsp honey', '¼ tsp black pepper powder'],
          steps: ['Mix well.', 'Consume slowly twice a day.'],
        ),
        RemedyDetail(
          name: 'Steam Inhalation',
          benefit: 'Clears nasal and throat passages',
          ingredients: ['Hot water bowl', '2 drops eucalyptus oil'],
          steps: ['Inhale steam for 5–7 minutes.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Anti-inflammatory and soothing',
          ingredients: ['1 cup warm milk', '½ tsp turmeric'],
          steps: ['Mix and drink before bed.'],
        ),
        RemedyDetail(
          name: 'Salt Gargle',
          benefit: 'Reduces throat soreness',
          ingredients: ['1 glass warm water', '½ tsp salt'],
          steps: ['Gargle twice daily.'],
        ),
        RemedyDetail(
          name: 'Licorice Tea',
          benefit: 'Soothes throat and reduces coughing',
          ingredients: ['1 tsp licorice root', '1 cup water'],
          steps: ['Boil and drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Decoction',
          benefit: 'Soothes throat and clears mucus',
          ingredients: ['1 stick cinnamon', '1 cup water'],
          steps: ['Boil and sip slowly.'],
        ),
        RemedyDetail(
          name: 'Lemon Honey Mix',
          benefit: 'Relieves dry cough and irritation',
          ingredients: ['1 tbsp honey', '1 tsp lemon juice'],
          steps: ['Mix and take 3 times a day.'],
        ),
      ],
    ),

    Remedy(
      ailmentEn: 'Fever',
      ailmentTe: 'జ్వరం',
      remedies: [
        RemedyDetail(
          name: 'Coriander Tea',
          benefit: 'Lowers temperature naturally',
          ingredients: ['1 tbsp coriander seeds', '2 cups water'],
          steps: ['Boil seeds in water.', 'Strain and sip warm.'],
        ),
        RemedyDetail(
          name: 'Tulsi Ginger Decoction',
          benefit: 'Boosts immunity and fights infection',
          ingredients: ['5 tulsi leaves', '1 inch ginger', '1 cup water'],
          steps: ['Boil all ingredients.', 'Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Rice Water',
          benefit: 'Hydrates and cools the body',
          ingredients: ['½ cup rice', '3 cups water'],
          steps: ['Boil and drink the strained water.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Vitamin C support for faster recovery',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Mix and drink daily.'],
        ),
        RemedyDetail(
          name: 'Fenugreek Water',
          benefit: 'Cools body and improves digestion',
          ingredients: ['1 tsp fenugreek seeds', '1 glass water'],
          steps: ['Soak overnight and drink in morning.'],
        ),
        RemedyDetail(
          name: 'Lemon Honey Water',
          benefit: 'Reduces fatigue and strengthens immunity',
          ingredients: ['1 tsp lemon juice', '1 tsp honey', '1 glass water'],
          steps: ['Mix and sip slowly.'],
        ),
        RemedyDetail(
          name: 'Peppermint Tea',
          benefit: 'Brings down body heat and relaxes muscles',
          ingredients: ['5 peppermint leaves', '1 cup hot water'],
          steps: ['Steep leaves for 5 minutes and drink.'],
        ),
        RemedyDetail(
          name: 'Coconut Water',
          benefit: 'Replenishes lost electrolytes',
          ingredients: ['1 fresh coconut'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Ginger-Lemon Decoction',
          benefit: 'Improves immunity and relieves chills',
          ingredients: ['1 inch ginger', '1 tsp lemon juice', '1 cup water'],
          steps: ['Boil ginger, strain, and add lemon juice.'],
        ),
        RemedyDetail(
          name: 'Tulsi Water',
          benefit: 'Reduces fever symptoms and purifies blood',
          ingredients: ['10 tulsi leaves', '2 cups water'],
          steps: ['Boil and drink lukewarm.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Cold',
      ailmentTe: 'జలుబు',
      remedies: [
        RemedyDetail(
          name: 'Steam Inhalation with Mint',
          benefit: 'Opens nasal passage and clears mucus',
          ingredients: ['Hot water bowl', 'Few mint leaves'],
          steps: ['Inhale steam for 10 minutes.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Reduces cold and improves sleep',
          ingredients: ['1 cup milk', '½ tsp turmeric'],
          steps: ['Warm and drink before bed.'],
        ),
        RemedyDetail(
          name: 'Ginger Honey Mix',
          benefit: 'Soothes throat and relieves congestion',
          ingredients: ['1 tsp ginger juice', '1 tsp honey'],
          steps: ['Mix and consume twice daily.'],
        ),
        RemedyDetail(
          name: 'Tulsi Tea',
          benefit: 'Natural expectorant for cold',
          ingredients: ['5 tulsi leaves', '1 cup water'],
          steps: ['Boil and drink warm.'],
        ),
        RemedyDetail(
          name: 'Black Pepper Soup',
          benefit: 'Clears mucus and warms body',
          ingredients: ['1 tsp black pepper', '2 cups vegetable broth'],
          steps: ['Boil and drink hot.'],
        ),
        RemedyDetail(
          name: 'Lemon Ginger Tea',
          benefit: 'Boosts vitamin C and relieves cold',
          ingredients: ['1 cup water', '1 tsp lemon juice', '1 inch ginger'],
          steps: ['Boil ginger, add lemon juice.'],
        ),
        RemedyDetail(
          name: 'Eucalyptus Steam',
          benefit: 'Unblocks sinuses naturally',
          ingredients: ['Hot water', '2 drops eucalyptus oil'],
          steps: ['Inhale steam for 10 minutes.'],
        ),
        RemedyDetail(
          name: 'Clove Water Gargle',
          benefit: 'Relieves sore throat',
          ingredients: ['2 cloves', '1 cup warm water'],
          steps: ['Boil cloves and gargle twice daily.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Tea',
          benefit: 'Warms the body and boosts immunity',
          ingredients: ['1 cinnamon stick', '1 cup hot water'],
          steps: ['Boil and sip slowly.'],
        ),
        RemedyDetail(
          name: 'Carom Seeds Steam',
          benefit: 'Decongests nasal passages',
          ingredients: ['1 tsp carom seeds', 'Hot water'],
          steps: ['Inhale steam deeply for 5 mins.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Headache',
      ailmentTe: 'తలనొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Peppermint Oil Massage',
          benefit: 'Relieves tension and calms nerves',
          ingredients: ['2 drops peppermint oil', '1 tsp coconut oil'],
          steps: ['Mix and gently massage temples for 5 mins.'],
        ),
        RemedyDetail(
          name: 'Ginger Paste',
          benefit: 'Reduces inflammation in head muscles',
          ingredients: ['1 inch ginger', 'Water for paste'],
          steps: ['Apply paste to forehead for 10 mins.', 'Wipe with cool cloth.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Paste',
          benefit: 'Relieves sinus headache',
          ingredients: ['1 tsp cinnamon powder', 'Water to make paste'],
          steps: ['Apply to forehead for 15 mins.', 'Rinse with lukewarm water.'],
        ),
        RemedyDetail(
          name: 'Basil Tea',
          benefit: 'Eases headache caused by fatigue',
          ingredients: ['5 basil leaves', '1 cup water'],
          steps: ['Boil leaves and drink warm.'],
        ),
        RemedyDetail(
          name: 'Lemon Peel Compress',
          benefit: 'Alleviates stress-induced headache',
          ingredients: ['Peel of 1 lemon'],
          steps: ['Rub peel on forehead for 5 mins.'],
        ),
        RemedyDetail(
          name: 'Coriander Seed Water',
          benefit: 'Cools body and relieves heat headache',
          ingredients: ['1 tsp coriander seeds', '1 cup water'],
          steps: ['Soak seeds overnight and drink water in morning.'],
        ),
        RemedyDetail(
          name: 'Lavender Steam',
          benefit: 'Soothes sinus congestion',
          ingredients: ['Hot water bowl', '2 drops lavender oil'],
          steps: ['Inhale steam for 5–7 mins.'],
        ),
        RemedyDetail(
          name: 'Clove Compress',
          benefit: 'Relieves pain from tension headaches',
          ingredients: ['2 cloves', '1 tsp coconut oil'],
          steps: ['Warm mixture and apply to temples.'],
        ),
        RemedyDetail(
          name: 'Hydration Therapy',
          benefit: 'Rehydrates body and prevents headaches',
          ingredients: ['1 glass lemon water', 'Pinch of salt'],
          steps: ['Drink when headache starts.'],
        ),
        RemedyDetail(
          name: 'Sleep and Rest',
          benefit: 'Balances nervous system',
          ingredients: ['Calm room', 'Deep breathing'],
          steps: ['Lie down and take 10 deep breaths.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Acidity',
      ailmentTe: 'ఆమ్లత్వం',
      remedies: [
        RemedyDetail(
          name: 'Cold Milk Drink',
          benefit: 'Neutralizes stomach acid quickly',
          ingredients: ['1 glass cold milk', 'Pinch of cardamom'],
          steps: ['Drink slowly when acidity occurs.'],
        ),
        RemedyDetail(
          name: 'Coconut Water',
          benefit: 'Cools stomach and prevents burning',
          ingredients: ['1 glass fresh coconut water'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Juice',
          benefit: 'Heals stomach lining and reduces acid',
          ingredients: ['2 tbsp aloe vera juice', '½ glass water'],
          steps: ['Mix and drink before meals.'],
        ),
        RemedyDetail(
          name: 'Fennel Seeds',
          benefit: 'Improves digestion and relieves acid reflux',
          ingredients: ['1 tsp fennel seeds'],
          steps: ['Chew after meals.'],
        ),
        RemedyDetail(
          name: 'Coriander Water',
          benefit: 'Balances pitta and calms acidity',
          ingredients: ['1 tsp coriander seeds', '1 glass water'],
          steps: ['Soak overnight and drink in morning.'],
        ),
        RemedyDetail(
          name: 'Banana',
          benefit: 'Provides natural antacid effect',
          ingredients: ['1 ripe banana'],
          steps: ['Eat when acidity starts.'],
        ),
        RemedyDetail(
          name: 'Cumin Water',
          benefit: 'Reduces bloating and acid buildup',
          ingredients: ['1 tsp cumin seeds', '1 glass water'],
          steps: ['Boil and drink after meals.'],
        ),
        RemedyDetail(
          name: 'Mint Leaves',
          benefit: 'Soothes stomach and improves bile flow',
          ingredients: ['5 mint leaves'],
          steps: ['Chew raw or add to water.'],
        ),
        RemedyDetail(
          name: 'Ginger Infusion',
          benefit: 'Prevents acid reflux and aids digestion',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and sip slowly.'],
        ),
        RemedyDetail(
          name: 'Lemon Water',
          benefit: 'Balances pH and relieves heartburn',
          ingredients: ['½ lemon', '1 glass warm water'],
          steps: ['Drink every morning empty stomach.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Indigestion',
      ailmentTe: 'అజీర్ణం',
      remedies: [
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Stimulates digestive fire',
          ingredients: ['1 inch ginger', '1 cup hot water'],
          steps: ['Boil and drink before meals.'],
        ),
        RemedyDetail(
          name: 'Cumin Fennel Water',
          benefit: 'Relieves bloating and heaviness',
          ingredients: ['½ tsp cumin', '½ tsp fennel', '1 glass water'],
          steps: ['Boil and sip warm.'],
        ),
        RemedyDetail(
          name: 'Lemon Honey Water',
          benefit: 'Aids digestion and relieves nausea',
          ingredients: ['1 tsp lemon juice', '½ tsp honey', '1 cup water'],
          steps: ['Mix and drink after meal.'],
        ),
        RemedyDetail(
          name: 'Ajwain Water',
          benefit: 'Relieves stomach discomfort',
          ingredients: ['1 tsp ajwain', '1 cup warm water'],
          steps: ['Boil and drink warm.'],
        ),
        RemedyDetail(
          name: 'Peppermint Tea',
          benefit: 'Relieves indigestion and bloating',
          ingredients: ['5 mint leaves', '1 cup hot water'],
          steps: ['Steep for 5 minutes and sip.'],
        ),
        RemedyDetail(
          name: 'Banana with Honey',
          benefit: 'Soothes stomach lining',
          ingredients: ['1 banana', '1 tsp honey'],
          steps: ['Mash together and eat slowly.'],
        ),
        RemedyDetail(
          name: 'Buttermilk with Cumin',
          benefit: 'Cools stomach and aids digestion',
          ingredients: ['1 cup buttermilk', 'Pinch of cumin powder'],
          steps: ['Mix and drink after meals.'],
        ),
        RemedyDetail(
          name: 'Asafoetida Water',
          benefit: 'Reduces gas and cramps',
          ingredients: ['Pinch of hing', '1 glass warm water'],
          steps: ['Drink after food.'],
        ),
        RemedyDetail(
          name: 'Triphala Drink',
          benefit: 'Improves digestion and detoxifies',
          ingredients: ['½ tsp triphala powder', '1 glass warm water'],
          steps: ['Drink before bedtime.'],
        ),
        RemedyDetail(
          name: 'Papaya',
          benefit: 'Rich in digestive enzymes',
          ingredients: ['1 small bowl papaya'],
          steps: ['Eat after meals to ease digestion.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Fatigue',
      ailmentTe: 'అలసట',
      remedies: [
        RemedyDetail(
          name: 'Ashwagandha Milk',
          benefit: 'Boosts strength and stamina',
          ingredients: ['1 tsp ashwagandha powder', '1 cup milk'],
          steps: ['Boil and drink before bed.'],
        ),
        RemedyDetail(
          name: 'Dates Almond Shake',
          benefit: 'Instant natural energy drink',
          ingredients: ['3 dates', '5 almonds', '1 cup milk'],
          steps: ['Blend and drink chilled.'],
        ),
        RemedyDetail(
          name: 'Ginger Lemon Tea',
          benefit: 'Rejuvenates and refreshes mind',
          ingredients: ['1 inch ginger', '1 tsp lemon juice', '1 cup water'],
          steps: ['Boil ginger and add lemon juice.'],
        ),
        RemedyDetail(
          name: 'Honey Water',
          benefit: 'Instant sugar and hydration boost',
          ingredients: ['1 tsp honey', '1 glass water'],
          steps: ['Mix and drink anytime.'],
        ),
        RemedyDetail(
          name: 'Tulsi Tea',
          benefit: 'Reduces mental exhaustion',
          ingredients: ['5 tulsi leaves', '1 cup water'],
          steps: ['Boil and drink warm.'],
        ),
        RemedyDetail(
          name: 'Banana Almond Smoothie',
          benefit: 'Rich in potassium and energy',
          ingredients: ['1 banana', '1 cup milk', '5 almonds'],
          steps: ['Blend and drink chilled.'],
        ),
        RemedyDetail(
          name: 'Ghee with Hot Water',
          benefit: 'Improves energy and digestion',
          ingredients: ['1 tsp ghee', '1 cup hot water'],
          steps: ['Mix and sip warm.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Vitamin C and rejuvenation',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Mix and drink in morning.'],
        ),
        RemedyDetail(
          name: 'Coconut Water',
          benefit: 'Hydrating and electrolyte-rich',
          ingredients: ['1 fresh coconut'],
          steps: ['Drink mid-morning.'],
        ),
        RemedyDetail(
          name: 'Brahmi Tea',
          benefit: 'Energizes brain and reduces stress',
          ingredients: ['1 tsp brahmi leaves', '1 cup water'],
          steps: ['Boil and sip slowly.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Skin Allergy',
      ailmentTe: 'చర్మ అలెర్జీ',
      remedies: [
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Soothes irritation and reduces redness',
          ingredients: ['1 tbsp aloe vera gel (fresh)'],
          steps: ['Apply directly to affected area twice a day.'],
        ),
        RemedyDetail(
          name: 'Neem Paste',
          benefit: 'Antibacterial and cooling effect on skin',
          ingredients: ['10 neem leaves', 'Water for paste'],
          steps: ['Grind leaves and apply to rash.', 'Wash off after 20 minutes.'],
        ),
        RemedyDetail(
          name: 'Coconut Oil Massage',
          benefit: 'Moisturizes and reduces itching',
          ingredients: ['1 tbsp virgin coconut oil'],
          steps: ['Massage lightly twice a day.'],
        ),
        RemedyDetail(
          name: 'Turmeric & Sandalwood Paste',
          benefit: 'Reduces inflammation and allergy marks',
          ingredients: ['½ tsp turmeric', '1 tsp sandalwood powder', 'Rose water'],
          steps: ['Mix and apply for 15 mins, rinse off.'],
        ),
        RemedyDetail(
          name: 'Basil Leaf Water',
          benefit: 'Antiseptic and soothing',
          ingredients: ['10 basil leaves', '2 cups water'],
          steps: ['Boil leaves, cool, and use water to rinse skin.'],
        ),
        RemedyDetail(
          name: 'Cucumber Pulp',
          benefit: 'Cools and hydrates inflamed skin',
          ingredients: ['½ cucumber (grated)'],
          steps: ['Apply pulp to affected area for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Oatmeal Bath',
          benefit: 'Relieves itching and softens skin',
          ingredients: ['½ cup oatmeal powder', 'Warm water bath'],
          steps: ['Soak body for 15 minutes.'],
        ),
        RemedyDetail(
          name: 'Rose Water Spray',
          benefit: 'Refreshes and tones skin',
          ingredients: ['2 tbsp rose water'],
          steps: ['Spray on rashes for instant relief.'],
        ),
        RemedyDetail(
          name: 'Sandalwood Rose Paste',
          benefit: 'Reduces redness and heat rashes',
          ingredients: ['1 tsp sandalwood', '1 tsp rose water'],
          steps: ['Apply to rash and wash after 20 mins.'],
        ),
        RemedyDetail(
          name: 'Honey Mask',
          benefit: 'Anti-inflammatory and nourishing',
          ingredients: ['1 tsp honey', '½ tsp lemon juice'],
          steps: ['Mix, apply thin layer, wash after 10 mins.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Menstrual Pain',
      ailmentTe: 'మాసిక నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Relieves cramps and improves flow',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and sip warm twice daily.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Tea',
          benefit: 'Soothes uterus and reduces pain',
          ingredients: ['1 stick cinnamon', '1 cup hot water'],
          steps: ['Boil and sip slowly.'],
        ),
        RemedyDetail(
          name: 'Fennel Water',
          benefit: 'Balances hormones and reduces cramps',
          ingredients: ['1 tsp fennel seeds', '1 cup hot water'],
          steps: ['Steep for 10 minutes and drink.'],
        ),
        RemedyDetail(
          name: 'Warm Compress',
          benefit: 'Relieves lower abdominal tension',
          ingredients: ['Hot water bag', 'Soft cloth'],
          steps: ['Apply on abdomen for 15 minutes.'],
        ),
        RemedyDetail(
          name: 'Cumin Water',
          benefit: 'Reduces bloating and cramps',
          ingredients: ['1 tsp cumin seeds', '1 glass water'],
          steps: ['Boil and drink after meals.'],
        ),
        RemedyDetail(
          name: 'Banana Smoothie',
          benefit: 'Replenishes potassium and relieves pain',
          ingredients: ['1 banana', '1 cup milk'],
          steps: ['Blend and drink chilled.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Juice',
          benefit: 'Balances menstrual flow naturally',
          ingredients: ['2 tbsp aloe vera juice', '½ glass water'],
          steps: ['Drink before breakfast.'],
        ),
        RemedyDetail(
          name: 'Tulsi Tea',
          benefit: 'Reduces stress and cramps',
          ingredients: ['5 tulsi leaves', '1 cup water'],
          steps: ['Boil and drink warm.'],
        ),
        RemedyDetail(
          name: 'Sesame Seeds',
          benefit: 'Improves blood flow and relieves pain',
          ingredients: ['1 tsp sesame seeds', '1 cup water'],
          steps: ['Boil and drink twice daily during periods.'],
        ),
        RemedyDetail(
          name: 'Cardamom Milk',
          benefit: 'Relieves muscle tension and calms body',
          ingredients: ['1 cup milk', '2 cardamoms'],
          steps: ['Boil and drink before bedtime.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Anxiety',
      ailmentTe: 'ఆందోళన',
      remedies: [
        RemedyDetail(
          name: 'Brahmi Tea',
          benefit: 'Calms the mind and enhances focus',
          ingredients: ['1 tsp brahmi leaves', '1 cup water'],
          steps: ['Boil and drink before bedtime.'],
        ),
        RemedyDetail(
          name: 'Ashwagandha Milk',
          benefit: 'Reduces stress and improves sleep quality',
          ingredients: ['1 tsp ashwagandha powder', '1 cup milk'],
          steps: ['Boil and drink warm.'],
        ),
        RemedyDetail(
          name: 'Chamomile Tea',
          benefit: 'Relieves anxiety and promotes relaxation',
          ingredients: ['1 tsp chamomile', '1 cup hot water'],
          steps: ['Steep for 5 minutes and sip slowly.'],
        ),
        RemedyDetail(
          name: 'Lavender Oil Massage',
          benefit: 'Soothes nerves and reduces tension',
          ingredients: ['2 drops lavender oil', '1 tsp carrier oil'],
          steps: ['Massage temples gently for 5 mins.'],
        ),
        RemedyDetail(
          name: 'Meditation Practice',
          benefit: 'Balances breathing and clears thoughts',
          ingredients: ['Calm space', '5–10 minutes of mindfulness'],
          steps: ['Sit quietly, focus on breathing.'],
        ),
        RemedyDetail(
          name: 'Tulsi Tea',
          benefit: 'Reduces cortisol levels naturally',
          ingredients: ['5 tulsi leaves', '1 cup water'],
          steps: ['Boil and drink in morning and evening.'],
        ),
        RemedyDetail(
          name: 'Warm Milk with Nutmeg',
          benefit: 'Improves sleep and calms mind',
          ingredients: ['1 cup warm milk', 'Pinch of nutmeg powder'],
          steps: ['Drink before bedtime.'],
        ),
        RemedyDetail(
          name: 'Deep Breathing Routine',
          benefit: 'Reduces panic and relaxes body',
          ingredients: ['Calm room', '4-7-8 breathing technique'],
          steps: ['Inhale 4s, hold 7s, exhale 8s. Repeat 5 times.'],
        ),
        RemedyDetail(
          name: 'Sandalwood Oil Rub',
          benefit: 'Brings cooling and emotional balance',
          ingredients: ['Few drops sandalwood oil'],
          steps: ['Rub on wrists and inhale gently.'],
        ),
        RemedyDetail(
          name: 'Yoga Nidra Practice',
          benefit: 'Deep relaxation for nervous system',
          ingredients: ['Comfortable space', 'Quiet environment'],
          steps: ['Lie down and listen to guided meditation.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Constipation',
      ailmentTe: 'మలబద్ధకం',
      remedies: [
        RemedyDetail(
          name: 'Triphala Water',
          benefit: 'Stimulates bowel movement naturally',
          ingredients: ['½ tsp triphala powder', '1 glass warm water'],
          steps: ['Drink before bedtime.'],
        ),
        RemedyDetail(
          name: 'Ghee with Warm Water',
          benefit: 'Lubricates intestines and softens stool',
          ingredients: ['1 tsp ghee', '1 cup hot water'],
          steps: ['Mix and drink on empty stomach.'],
        ),
        RemedyDetail(
          name: 'Papaya Breakfast',
          benefit: 'Rich in fiber and improves digestion',
          ingredients: ['1 bowl ripe papaya'],
          steps: ['Eat daily in the morning.'],
        ),
        RemedyDetail(
          name: 'Flaxseed Drink',
          benefit: 'Adds fiber and relieves constipation',
          ingredients: ['1 tsp flaxseeds', '1 glass warm water'],
          steps: ['Soak overnight and drink in the morning.'],
        ),
        RemedyDetail(
          name: 'Lemon Honey Water',
          benefit: 'Activates digestion and relieves bloating',
          ingredients: ['½ lemon', '1 tsp honey', '1 glass warm water'],
          steps: ['Drink every morning before food.'],
        ),
        RemedyDetail(
          name: 'Figs Soaked in Water',
          benefit: 'Natural laxative and rich in fiber',
          ingredients: ['3 dried figs', '½ cup water'],
          steps: ['Soak overnight and eat in morning.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Dehydration',
      ailmentTe: 'నీటి లోపం',
      remedies: [
        RemedyDetail(
          name: 'Coconut Water',
          benefit: 'Restores electrolytes naturally',
          ingredients: ['1 fresh coconut'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Lemon Salt Drink',
          benefit: 'Balances sodium and potassium',
          ingredients: ['½ lemon', 'Pinch of salt', '1 glass water'],
          steps: ['Mix and drink twice a day.'],
        ),
        RemedyDetail(
          name: 'Buttermilk',
          benefit: 'Hydrates and cools body',
          ingredients: ['1 cup buttermilk', 'Pinch of cumin powder'],
          steps: ['Drink after lunch.'],
        ),
        RemedyDetail(
          name: 'Cucumber Juice',
          benefit: 'Rich in water and minerals',
          ingredients: ['1 cucumber', '½ glass water'],
          steps: ['Blend and drink chilled.'],
        ),
        RemedyDetail(
          name: 'Watermelon Juice',
          benefit: 'Prevents dehydration and fatigue',
          ingredients: ['1 bowl watermelon', 'Few mint leaves'],
          steps: ['Blend and serve cool.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Toothache',
      ailmentTe: 'పళ్ళ నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Clove Oil Application',
          benefit: 'Natural antiseptic and pain relief',
          ingredients: ['1 drop clove oil', 'Cotton swab'],
          steps: ['Apply on the aching tooth gently.'],
        ),
        RemedyDetail(
          name: 'Salt Water Rinse',
          benefit: 'Reduces infection and swelling',
          ingredients: ['½ tsp salt', '1 glass warm water'],
          steps: ['Gargle for 30 seconds twice a day.'],
        ),
        RemedyDetail(
          name: 'Garlic Paste',
          benefit: 'Kills bacteria and relieves pain',
          ingredients: ['1 garlic clove', 'Pinch of salt'],
          steps: ['Crush and apply paste on tooth.'],
        ),
        RemedyDetail(
          name: 'Guava Leaf Chew',
          benefit: 'Antibacterial for oral health',
          ingredients: ['2 fresh guava leaves'],
          steps: ['Chew slowly for 5 minutes.'],
        ),
        RemedyDetail(
          name: 'Peppermint Tea Rinse',
          benefit: 'Soothes gums and refreshes breath',
          ingredients: ['1 tsp dried peppermint', '1 cup water'],
          steps: ['Boil, cool slightly, and rinse mouth.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Insomnia',
      ailmentTe: 'నిద్రలేమి',
      remedies: [
        RemedyDetail(
          name: 'Warm Milk with Nutmeg',
          benefit: 'Promotes sound sleep',
          ingredients: ['1 cup milk', 'Pinch of nutmeg'],
          steps: ['Drink before bed.'],
        ),
        RemedyDetail(
          name: 'Chamomile Tea',
          benefit: 'Calms the nervous system',
          ingredients: ['1 tsp chamomile', '1 cup hot water'],
          steps: ['Steep for 5 mins and sip.'],
        ),
        RemedyDetail(
          name: 'Foot Massage with Oil',
          benefit: 'Relaxes body for deep sleep',
          ingredients: ['1 tsp sesame oil'],
          steps: ['Massage soles of feet for 10 mins before bed.'],
        ),
        RemedyDetail(
          name: 'Meditation and Deep Breathing',
          benefit: 'Reduces anxiety and aids sleep',
          ingredients: ['Quiet space', '5 mins slow breathing'],
          steps: ['Focus on breathing rhythm.'],
        ),
        RemedyDetail(
          name: 'Banana Snack',
          benefit: 'Contains magnesium and tryptophan for sleep',
          ingredients: ['1 banana'],
          steps: ['Eat 1 hour before bed.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'High Blood Pressure',
      ailmentTe: 'రక్తపోటు',
      remedies: [
        RemedyDetail(
          name: 'Garlic Water',
          benefit: 'Lowers cholesterol and blood pressure',
          ingredients: ['1 crushed garlic clove', '1 glass water'],
          steps: ['Soak overnight and drink in morning.'],
        ),
        RemedyDetail(
          name: 'Coriander Juice',
          benefit: 'Natural coolant and BP regulator',
          ingredients: ['10 coriander leaves', '½ glass water'],
          steps: ['Blend and drink daily.'],
        ),
        RemedyDetail(
          name: 'Banana',
          benefit: 'Rich in potassium, helps lower BP',
          ingredients: ['1 banana'],
          steps: ['Eat once daily.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Improves circulation and heart health',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Drink every morning.'],
        ),
        RemedyDetail(
          name: 'Lemon Water',
          benefit: 'Detoxifies and relaxes arteries',
          ingredients: ['½ lemon', '1 glass warm water'],
          steps: ['Drink daily morning.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Low Immunity',
      ailmentTe: 'రోగనిరోధక శక్తి తక్కువ',
      remedies: [
        RemedyDetail(
          name: 'Tulsi Tea',
          benefit: 'Enhances immune defense',
          ingredients: ['5 tulsi leaves', '1 cup water'],
          steps: ['Boil and sip twice daily.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Rich in Vitamin C and antioxidants',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Drink daily on empty stomach.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Anti-inflammatory and immunity booster',
          ingredients: ['1 cup milk', '½ tsp turmeric'],
          steps: ['Boil and drink before sleep.'],
        ),
        RemedyDetail(
          name: 'Honey Ginger Mix',
          benefit: 'Antibacterial and energizing',
          ingredients: ['1 tsp honey', '1 tsp ginger juice'],
          steps: ['Mix and take daily morning.'],
        ),
        RemedyDetail(
          name: 'Giloy Juice',
          benefit: 'Detoxifies and boosts white blood cells',
          ingredients: ['30ml giloy juice', '½ glass water'],
          steps: ['Drink daily before breakfast.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Eye Strain',
      ailmentTe: 'కంటి అలసట',
      remedies: [
        RemedyDetail(
          name: 'Rose Water Drops',
          benefit: 'Cools and cleanses eyes',
          ingredients: ['2 drops rose water'],
          steps: ['Apply to each eye before bed.'],
        ),
        RemedyDetail(
          name: 'Cucumber Slices',
          benefit: 'Reduces puffiness and strain',
          ingredients: ['2 cucumber slices'],
          steps: ['Place over eyes for 10 minutes.'],
        ),
        RemedyDetail(
          name: 'Amla Water Wash',
          benefit: 'Improves vision and reduces dryness',
          ingredients: ['1 tsp amla powder', '1 glass water'],
          steps: ['Soak overnight and wash eyes in morning.'],
        ),
        RemedyDetail(
          name: 'Blinking Exercise',
          benefit: 'Lubricates eyes naturally',
          ingredients: ['5 minutes calm environment'],
          steps: ['Blink eyes continuously for 30 seconds.'],
        ),
        RemedyDetail(
          name: 'Triphala Eye Rinse',
          benefit: 'Soothes irritation and strengthens vision',
          ingredients: ['½ tsp triphala powder', '1 glass water'],
          steps: ['Soak overnight, strain, and rinse eyes gently.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Hair Fall',
      ailmentTe: 'జుట్టు రాలడం',
      remedies: [
        RemedyDetail(
          name: 'Bhringraj Oil Massage',
          benefit: 'Strengthens roots and promotes growth',
          ingredients: ['2 tbsp bhringraj oil', 'Warm water bowl'],
          steps: ['Warm oil and massage scalp 10 mins before bath.'],
        ),
        RemedyDetail(
          name: 'Amla Hair Pack',
          benefit: 'Rich in vitamin C and nourishes hair follicles',
          ingredients: ['2 tsp amla powder', '2 tsp curd'],
          steps: ['Mix and apply to scalp for 20 mins before rinse.'],
        ),
        RemedyDetail(
          name: 'Coconut Oil & Curry Leaves',
          benefit: 'Prevents greying and boosts hair health',
          ingredients: ['10 curry leaves', '3 tbsp coconut oil'],
          steps: ['Heat until leaves crackle; cool and apply to scalp.'],
        ),
        RemedyDetail(
          name: 'Fenugreek Seeds Paste',
          benefit: 'Strengthens hair and reduces dandruff',
          ingredients: ['2 tsp fenugreek seeds', 'Soak overnight'],
          steps: ['Grind into paste and apply 30 mins before bath.'],
        ),
        RemedyDetail(
          name: 'Onion Juice',
          benefit: 'Stimulates hair follicles and regrowth',
          ingredients: ['1 small onion'],
          steps: ['Extract juice and apply to scalp twice weekly.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Dandruff',
      ailmentTe: 'తలలో పొడి',
      remedies: [
        RemedyDetail(
          name: 'Lemon Juice Massage',
          benefit: 'Removes scalp flakes and excess oil',
          ingredients: ['1 lemon'],
          steps: ['Massage into scalp before bath; rinse after 10 mins.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Soothes scalp and prevents dryness',
          ingredients: ['2 tbsp aloe vera gel'],
          steps: ['Apply for 15 mins and rinse with mild shampoo.'],
        ),
        RemedyDetail(
          name: 'Fenugreek Paste',
          benefit: 'Fights fungal dandruff naturally',
          ingredients: ['2 tsp soaked fenugreek seeds'],
          steps: ['Grind and apply as mask for 30 mins.'],
        ),
        RemedyDetail(
          name: 'Coconut Oil & Neem',
          benefit: 'Antifungal and moisturizing blend',
          ingredients: ['10 neem leaves', '3 tbsp coconut oil'],
          steps: ['Boil, cool, and apply twice weekly.'],
        ),
        RemedyDetail(
          name: 'Apple Cider Vinegar Rinse',
          benefit: 'Balances scalp pH and removes buildup',
          ingredients: ['2 tbsp ACV', '1 cup water'],
          steps: ['Rinse hair after shampoo once a week.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Joint Pain',
      ailmentTe: 'కీళ్ల నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Reduces inflammation and stiffness',
          ingredients: ['1 cup milk', '½ tsp turmeric powder'],
          steps: ['Boil and drink daily before sleep.'],
        ),
        RemedyDetail(
          name: 'Castor Oil Massage',
          benefit: 'Lubricates joints and eases movement',
          ingredients: ['2 tsp castor oil'],
          steps: ['Warm and massage painful joints gently.'],
        ),
        RemedyDetail(
          name: 'Fenugreek Seeds',
          benefit: 'Anti-inflammatory and pain relieving',
          ingredients: ['1 tsp fenugreek seeds'],
          steps: ['Soak overnight and eat in morning.'],
        ),
        RemedyDetail(
          name: 'Eucalyptus Oil Rub',
          benefit: 'Soothes joint pain and improves blood flow',
          ingredients: ['2 drops eucalyptus oil', '1 tsp sesame oil'],
          steps: ['Massage onto affected joints daily.'],
        ),
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Relieves swelling and stiffness',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and sip twice daily.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Diabetes',
      ailmentTe: 'మధుమేహం',
      remedies: [
        RemedyDetail(
          name: 'Bitter Gourd Juice',
          benefit: 'Lowers blood sugar naturally',
          ingredients: ['1 small bitter gourd', '½ cup water'],
          steps: ['Blend and drink daily on empty stomach.'],
        ),
        RemedyDetail(
          name: 'Fenugreek Water',
          benefit: 'Improves insulin sensitivity',
          ingredients: ['1 tsp fenugreek seeds', '1 glass water'],
          steps: ['Soak overnight and drink in morning.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Rich in vitamin C and controls glucose',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Drink every morning.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Tea',
          benefit: 'Improves sugar metabolism',
          ingredients: ['1 stick cinnamon', '1 cup hot water'],
          steps: ['Boil and sip daily morning.'],
        ),
        RemedyDetail(
          name: 'Neem Leaf Juice',
          benefit: 'Cleanses blood and supports pancreas',
          ingredients: ['5 neem leaves', '½ cup water'],
          steps: ['Grind and consume in morning.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Cold',
      ailmentTe: 'జలుబు',
      remedies: [
        RemedyDetail(
          name: 'Tulsi Ginger Tea',
          benefit: 'Clears mucus and improves breathing',
          ingredients: ['5 tulsi leaves', '1 inch ginger', '1 cup water'],
          steps: ['Boil and sip warm twice daily.'],
        ),
        RemedyDetail(
          name: 'Steam Inhalation',
          benefit: 'Opens nasal passages',
          ingredients: ['Bowl of hot water', '2 drops eucalyptus oil'],
          steps: ['Inhale steam for 5 minutes.'],
        ),
        RemedyDetail(
          name: 'Honey Lemon Water',
          benefit: 'Boosts immunity and soothes throat',
          ingredients: ['1 tsp honey', '½ lemon', '1 glass warm water'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Antibacterial and strengthens lungs',
          ingredients: ['1 cup milk', '½ tsp turmeric'],
          steps: ['Boil and drink at bedtime.'],
        ),
        RemedyDetail(
          name: 'Pepper Rasam',
          benefit: 'Decongests nose and throat',
          ingredients: ['Black pepper', 'Garlic', 'Tamarind juice'],
          steps: ['Boil and sip hot like soup.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Low Concentration',
      ailmentTe: 'ఏకాగ్రత తక్కువగా ఉండటం',
      remedies: [
        RemedyDetail(
          name: 'Brahmi Tea',
          benefit: 'Improves memory and focus',
          ingredients: ['1 tsp brahmi leaves', '1 cup water'],
          steps: ['Boil and drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Almond Milk',
          benefit: 'Nourishes brain cells',
          ingredients: ['5 soaked almonds', '1 cup milk'],
          steps: ['Blend and drink every morning.'],
        ),
        RemedyDetail(
          name: 'Ashwagandha Tonic',
          benefit: 'Reduces mental fatigue and anxiety',
          ingredients: ['1 tsp ashwagandha powder', '1 cup warm milk'],
          steps: ['Drink before bedtime.'],
        ),
        RemedyDetail(
          name: 'Meditation Practice',
          benefit: 'Calms mind and enhances memory',
          ingredients: ['Quiet space', '5 minutes daily practice'],
          steps: ['Focus on breath awareness.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Obesity',
      ailmentTe: 'అధిక బరువు',
      remedies: [
        RemedyDetail(
          name: 'Lemon Honey Water',
          benefit: 'Burns fat naturally',
          ingredients: ['½ lemon', '1 tsp honey', '1 glass warm water'],
          steps: ['Drink daily on empty stomach.'],
        ),
        RemedyDetail(
          name: 'Green Tea',
          benefit: 'Boosts metabolism and burns fat',
          ingredients: ['1 tsp green tea leaves', '1 cup water'],
          steps: ['Steep for 3 minutes and sip warm.'],
        ),
        RemedyDetail(
          name: 'Ginger Lemon Mix',
          benefit: 'Improves digestion and reduces appetite',
          ingredients: ['1 inch ginger', '1 tsp lemon juice'],
          steps: ['Mix and drink before meals.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Water',
          benefit: 'Regulates blood sugar and fat storage',
          ingredients: ['½ tsp cinnamon powder', '1 cup water'],
          steps: ['Boil and sip before breakfast.'],
        ),
        RemedyDetail(
          name: 'Triphala Powder Drink',
          benefit: 'Cleanses digestive system',
          ingredients: ['½ tsp triphala powder', '1 glass warm water'],
          steps: ['Drink before bedtime.'],
        ),
      ],
    ),
    Remedy(
      ailmentEn: 'Asthma',
      ailmentTe: 'ఆస్తమా',
      remedies: [
        RemedyDetail(
          name: 'Honey-Ginger Mix',
          benefit: 'Opens airways and reduces phlegm',
          ingredients: ['1 tsp honey', '½ tsp ginger juice'],
          steps: ['Mix and take twice daily.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Relieves inflammation in lungs',
          ingredients: ['1 cup milk', '½ tsp turmeric powder'],
          steps: ['Boil and drink before bed.'],
        ),
        RemedyDetail(
          name: 'Black Pepper & Tulsi Tea',
          benefit: 'Clears mucus and eases breathing',
          ingredients: ['5 tulsi leaves', '1 pinch pepper', '1 cup water'],
          steps: ['Boil and sip warm.'],
        ),
        RemedyDetail(
          name: 'Garlic Water',
          benefit: 'Improves lung capacity',
          ingredients: ['2 garlic cloves', '1 glass water'],
          steps: ['Boil and drink daily morning.'],
        ),
        RemedyDetail(
          name: 'Steam Inhalation',
          benefit: 'Relieves nasal blockage',
          ingredients: ['Bowl hot water', '2 drops eucalyptus oil'],
          steps: ['Inhale steam for 5 minutes.'],
        ),
      ],
    ),
    // 26. Migraine
    Remedy(
      ailmentEn: 'Migraine',
      ailmentTe: 'మైగ్రేన్',
      remedies: [
        RemedyDetail(
          name: 'Peppermint Oil Massage',
          benefit: 'Relieves throbbing pain and tension',
          ingredients: ['2 drops peppermint oil', '1 tsp coconut oil'],
          steps: ['Massage temples gently for 5 mins.'],
        ),
        RemedyDetail(
          name: 'Ginger Lemon Tea',
          benefit: 'Improves blood flow and reduces nausea',
          ingredients: ['1 inch ginger', '½ lemon', '1 cup water'],
          steps: ['Boil and sip twice daily.'],
        ),
        RemedyDetail(
          name: 'Cold Compress',
          benefit: 'Reduces head pressure',
          ingredients: ['Cold towel', 'Bowl of ice water'],
          steps: ['Apply to forehead for 10 mins.'],
        ),
      ],
    ),

// 27. Acne
    Remedy(
      ailmentEn: 'Acne',
      ailmentTe: 'మొటిమలు',
      remedies: [
        RemedyDetail(
          name: 'Neem Face Pack',
          benefit: 'Clears acne and reduces inflammation',
          ingredients: ['10 neem leaves', '1 tsp turmeric'],
          steps: ['Grind to paste and apply 15 mins.'],
        ),
        RemedyDetail(
          name: 'Multani Mitti Pack',
          benefit: 'Absorbs oil and tightens pores',
          ingredients: ['2 tbsp multani mitti', 'Rose water'],
          steps: ['Apply evenly and wash after drying.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Heals pimples and soothes skin',
          ingredients: ['1 tbsp aloe vera gel'],
          steps: ['Apply overnight on acne-prone areas.'],
        ),
      ],
    ),

// 28. Sinusitis
    Remedy(
      ailmentEn: 'Sinusitis',
      ailmentTe: 'సైనసైటిస్',
      remedies: [
        RemedyDetail(
          name: 'Steam Inhalation',
          benefit: 'Clears sinus congestion',
          ingredients: ['Hot water bowl', 'Eucalyptus oil (2 drops)'],
          steps: ['Inhale steam 10 minutes twice daily.'],
        ),
        RemedyDetail(
          name: 'Ginger Honey Mix',
          benefit: 'Reduces inflammation in sinuses',
          ingredients: ['1 tsp ginger juice', '1 tsp honey'],
          steps: ['Consume twice daily.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Reduces mucus formation',
          ingredients: ['1 cup milk', '½ tsp turmeric'],
          steps: ['Drink before bedtime.'],
        ),
      ],
    ),

// 29. Cold Sores
    Remedy(
      ailmentEn: 'Cold Sores',
      ailmentTe: 'చల్లటి పుంట్లు',
      remedies: [
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Heals and cools affected skin',
          ingredients: ['1 tbsp aloe vera gel'],
          steps: ['Apply twice daily on sores.'],
        ),
        RemedyDetail(
          name: 'Honey Application',
          benefit: 'Natural antiviral for cold sores',
          ingredients: ['1 tsp pure honey'],
          steps: ['Apply thin layer 3 times a day.'],
        ),
      ],
    ),

// 30. Weak Bones
    Remedy(
      ailmentEn: 'Weak Bones',
      ailmentTe: 'బలహీన ఎముకలు',
      remedies: [
        RemedyDetail(
          name: 'Sesame Seeds',
          benefit: 'Rich in calcium and strengthens bones',
          ingredients: ['1 tbsp sesame seeds'],
          steps: ['Eat daily morning.'],
        ),
        RemedyDetail(
          name: 'Drumstick Soup',
          benefit: 'Supports bone density and joint strength',
          ingredients: ['5 drumsticks', 'Water', 'Salt'],
          steps: ['Boil and drink daily.'],
        ),
      ],
    ),

// 31. Kidney Stones
    Remedy(
      ailmentEn: 'Kidney Stones',
      ailmentTe: 'మూత్రపిండ రాళ్లు',
      remedies: [
        RemedyDetail(
          name: 'Coconut Water',
          benefit: 'Flushes out toxins and stones',
          ingredients: ['1 coconut'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Basil Juice',
          benefit: 'Dissolves small stones naturally',
          ingredients: ['5 basil leaves', '1 tsp honey'],
          steps: ['Mix and take daily.'],
        ),
        RemedyDetail(
          name: 'Lemon Juice + Olive Oil',
          benefit: 'Cleanses urinary tract',
          ingredients: ['2 tbsp lemon juice', '1 tbsp olive oil'],
          steps: ['Drink once daily with water.'],
        ),
      ],
    ),

// 32. PCOS
    Remedy(
      ailmentEn: 'PCOS',
      ailmentTe: 'పిసిఓఎస్',
      remedies: [
        RemedyDetail(
          name: 'Cinnamon Water',
          benefit: 'Regulates menstrual cycle',
          ingredients: ['1 stick cinnamon', '1 cup water'],
          steps: ['Boil and sip daily morning.'],
        ),
        RemedyDetail(
          name: 'Fenugreek Seeds',
          benefit: 'Balances insulin levels',
          ingredients: ['1 tsp fenugreek seeds', '1 glass water'],
          steps: ['Soak overnight and drink.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Juice',
          benefit: 'Regulates hormones',
          ingredients: ['2 tbsp aloe vera juice', '½ glass water'],
          steps: ['Drink daily on empty stomach.'],
        ),
      ],
    ),

// 33. Weak Digestion
    Remedy(
      ailmentEn: 'Weak Digestion',
      ailmentTe: 'జీర్ణ శక్తి బలహీనత',
      remedies: [
        RemedyDetail(
          name: 'Jeera Water',
          benefit: 'Stimulates digestive fire (Agni)',
          ingredients: ['1 tsp cumin seeds', '1 glass water'],
          steps: ['Boil and sip warm after meals.'],
        ),
        RemedyDetail(
          name: 'Ajwain + Salt Mix',
          benefit: 'Relieves gas and bloating',
          ingredients: ['1 tsp ajwain', 'Pinch of black salt'],
          steps: ['Chew after meals.'],
        ),
      ],
    ),

// 34. Pimples & Oily Skin
    Remedy(
      ailmentEn: 'Oily Skin',
      ailmentTe: 'తైలస్రావ చర్మం',
      remedies: [
        RemedyDetail(
          name: 'Sandalwood Paste',
          benefit: 'Controls oil and gives glow',
          ingredients: ['1 tsp sandalwood powder', 'Rose water'],
          steps: ['Apply and rinse after 15 mins.'],
        ),
        RemedyDetail(
          name: 'Tomato Juice',
          benefit: 'Shrinks pores and brightens skin',
          ingredients: ['1 tomato'],
          steps: ['Rub gently on face and wash off.'],
        ),
      ],
    ),

// 35. Back Pain (already done but extended)
    Remedy(
      ailmentEn: 'Back Pain (Extended)',
      ailmentTe: 'వెన్నునొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Warm Castor Oil Massage',
          benefit: 'Relieves chronic pain',
          ingredients: ['2 tsp castor oil'],
          steps: ['Massage and apply warm towel.'],
        ),
        RemedyDetail(
          name: 'Yoga Stretches',
          benefit: 'Improves flexibility',
          ingredients: ['Matsyasana', 'Bhujangasana'],
          steps: ['Practice 10 mins daily.'],
        ),
      ],
    ),

// 36. Weak Eyesight
    Remedy(
      ailmentEn: 'Weak Eyesight',
      ailmentTe: 'కంటి చూపు బలహీనత',
      remedies: [
        RemedyDetail(
          name: 'Triphala Water Wash',
          benefit: 'Improves vision clarity',
          ingredients: ['½ tsp triphala', '1 cup water'],
          steps: ['Soak overnight and rinse eyes in morning.'],
        ),
        RemedyDetail(
          name: 'Carrot Juice',
          benefit: 'Rich in Vitamin A for eyesight',
          ingredients: ['2 carrots'],
          steps: ['Juice and drink daily morning.'],
        ),
      ],
    ),

// 37. Cold Feet / Poor Circulation
    Remedy(
      ailmentEn: 'Poor Blood Circulation',
      ailmentTe: 'రక్త ప్రసరణ తక్కువ',
      remedies: [
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Improves blood flow and warmth',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and sip twice daily.'],
        ),
        RemedyDetail(
          name: 'Foot Massage',
          benefit: 'Stimulates circulation',
          ingredients: ['Sesame oil (2 tsp)'],
          steps: ['Massage feet for 5 minutes.'],
        ),
      ],
    ),

// 38. Cholesterol
    Remedy(
      ailmentEn: 'High Cholesterol',
      ailmentTe: 'కొలెస్ట్రాల్ ఎక్కువ',
      remedies: [
        RemedyDetail(
          name: 'Garlic Clove',
          benefit: 'Reduces LDL cholesterol',
          ingredients: ['1 raw garlic clove'],
          steps: ['Eat daily on empty stomach.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Improves heart health',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Drink in morning.'],
        ),
      ],
    ),

// 39. Mouth Ulcers
    Remedy(
      ailmentEn: 'Mouth Ulcers',
      ailmentTe: 'నోటి పుండ్లు',
      remedies: [
        RemedyDetail(
          name: 'Honey & Turmeric Mix',
          benefit: 'Heals ulcers quickly',
          ingredients: ['½ tsp turmeric', '1 tsp honey'],
          steps: ['Apply on ulcers twice a day.'],
        ),
        RemedyDetail(
          name: 'Coconut Milk Rinse',
          benefit: 'Soothes pain and irritation',
          ingredients: ['2 tbsp coconut milk'],
          steps: ['Rinse mouth twice daily.'],
        ),
      ],
    ),

// 40. Ear Pain
    Remedy(
      ailmentEn: 'Ear Pain',
      ailmentTe: 'చెవి నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Garlic Oil Drops',
          benefit: 'Natural antibiotic relief',
          ingredients: ['1 garlic clove', '1 tsp sesame oil'],
          steps: ['Warm, cool slightly, and put 2 drops in ear.'],
        ),
        RemedyDetail(
          name: 'Warm Compress',
          benefit: 'Eases pain instantly',
          ingredients: ['Warm cloth'],
          steps: ['Hold over ear for 10 mins.'],
        ),
      ],
    ),

// 41. Dry Skin
    Remedy(
      ailmentEn: 'Dry Skin',
      ailmentTe: 'చర్మం పొడిగా ఉండటం',
      remedies: [
        RemedyDetail(
          name: 'Coconut Oil Massage',
          benefit: 'Hydrates and restores glow',
          ingredients: ['2 tsp coconut oil'],
          steps: ['Massage before bath.'],
        ),
        RemedyDetail(
          name: 'Honey Mask',
          benefit: 'Moisturizes and softens skin',
          ingredients: ['1 tsp honey', '½ tsp olive oil'],
          steps: ['Apply for 15 mins then rinse.'],
        ),
      ],
    ),

// 42. Low Appetite
    Remedy(
      ailmentEn: 'Low Appetite',
      ailmentTe: 'ఆహారం తక్కువగా తినడం',
      remedies: [
        RemedyDetail(
          name: 'Ginger Salt Mix',
          benefit: 'Stimulates hunger',
          ingredients: ['1 inch ginger', 'Pinch of salt'],
          steps: ['Eat before meals.'],
        ),
        RemedyDetail(
          name: 'Jeera Water',
          benefit: 'Improves digestion and taste',
          ingredients: ['1 tsp cumin', '1 glass water'],
          steps: ['Boil and drink warm.'],
        ),
      ],
    ),

// 43. Weak Nails
    Remedy(
      ailmentEn: 'Weak Nails',
      ailmentTe: 'బలహీన గోళ్లు',
      remedies: [
        RemedyDetail(
          name: 'Coconut Oil Massage',
          benefit: 'Strengthens and prevents breakage',
          ingredients: ['Few drops coconut oil'],
          steps: ['Massage nails daily.'],
        ),
        RemedyDetail(
          name: 'Biotin-Rich Foods',
          benefit: 'Promotes nail growth',
          ingredients: ['Almonds', 'Eggs', 'Sweet potatoes'],
          steps: ['Add to diet regularly.'],
        ),
      ],
    ),

// 44. Hair Dandruff (Dry Type)
    Remedy(
      ailmentEn: 'Dry Dandruff',
      ailmentTe: 'పొడి తల చర్మం',
      remedies: [
        RemedyDetail(
          name: 'Aloe + Olive Oil',
          benefit: 'Moisturizes scalp and removes flakes',
          ingredients: ['2 tbsp aloe vera gel', '1 tsp olive oil'],
          steps: ['Apply for 20 mins before washing.'],
        ),
      ],
    ),

// 45. Sore Throat
    Remedy(
      ailmentEn: 'Sore Throat',
      ailmentTe: 'గొంతు నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Salt Water Gargle',
          benefit: 'Kills germs and soothes throat',
          ingredients: ['½ tsp salt', '1 glass warm water'],
          steps: ['Gargle twice a day.'],
        ),
        RemedyDetail(
          name: 'Honey Lemon Tea',
          benefit: 'Reduces throat pain',
          ingredients: ['1 tsp honey', '½ lemon', '1 cup warm water'],
          steps: ['Sip twice daily.'],
        ),
      ],
    ),

// 46. Cold Hands
    Remedy(
      ailmentEn: 'Cold Hands',
      ailmentTe: 'చల్లటి చేతులు',
      remedies: [
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Warms the body',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and sip twice daily.'],
        ),
      ],
    ),

// 47. Gas / Bloating
    Remedy(
      ailmentEn: 'Gas & Bloating',
      ailmentTe: 'వాయువు',
      remedies: [
        RemedyDetail(
          name: 'Ajwain Water',
          benefit: 'Relieves bloating and discomfort',
          ingredients: ['1 tsp ajwain', '1 glass water'],
          steps: ['Boil and sip warm after meals.'],
        ),
        RemedyDetail(
          name: 'Cumin + Fennel Mix',
          benefit: 'Improves digestion',
          ingredients: ['½ tsp cumin', '½ tsp fennel'],
          steps: ['Chew after meals.'],
        ),
      ],
    ),

// 48. Dark Circles
    Remedy(
      ailmentEn: 'Dark Circles',
      ailmentTe: 'కంటి చుట్టూ నలుపు',
      remedies: [
        RemedyDetail(
          name: 'Cucumber Pads',
          benefit: 'Reduces pigmentation and puffiness',
          ingredients: ['2 cucumber slices'],
          steps: ['Place on eyes for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Almond Oil Massage',
          benefit: 'Lightens under-eye area',
          ingredients: ['2 drops almond oil'],
          steps: ['Apply gently before sleep.'],
        ),
      ],
    ),

// 49. Nose Bleeding (Heat)
    Remedy(
      ailmentEn: 'Nose Bleeding',
      ailmentTe: 'ముక్కు రక్తస్రావం',
      remedies: [
        RemedyDetail(
          name: 'Coriander Juice',
          benefit: 'Cools body and stops bleeding',
          ingredients: ['Fresh coriander leaves', '1 tsp sugar'],
          steps: ['Grind, strain, and drink once.'],
        ),
      ],
    ),

// 50. Stress
    Remedy(
      ailmentEn: 'Stress',
      ailmentTe: 'మానసిక ఒత్తిడి',
      remedies: [
        RemedyDetail(
          name: 'Brahmi Tea',
          benefit: 'Relaxes mind and enhances mood',
          ingredients: ['1 tsp brahmi', '1 cup water'],
          steps: ['Boil and sip warm.'],
        ),
        RemedyDetail(
          name: 'Deep Breathing',
          benefit: 'Reduces cortisol and anxiety',
          ingredients: ['Quiet space', '5 minutes time'],
          steps: ['Inhale deep for 4s, hold 4s, exhale 4s.'],
        ),
      ],
    ),
    // 51. Cold Feet (Extended)
    Remedy(
      ailmentEn: 'Cold Feet',
      ailmentTe: 'చల్లటి పాదాలు',
      remedies: [
        RemedyDetail(
          name: 'Mustard Foot Soak',
          benefit: 'Improves blood circulation and warmth',
          ingredients: ['2 tbsp mustard powder', 'Warm water tub'],
          steps: ['Soak feet for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Sesame Oil Massage',
          benefit: 'Promotes warmth and relieves numbness',
          ingredients: ['2 tsp sesame oil'],
          steps: ['Massage before bedtime.'],
        ),
      ],
    ),

// 52. Cracked Heels
    Remedy(
      ailmentEn: 'Cracked Heels',
      ailmentTe: 'పగిలిన మడమలు',
      remedies: [
        RemedyDetail(
          name: 'Ghee Massage',
          benefit: 'Softens dry and cracked heels',
          ingredients: ['1 tsp cow ghee'],
          steps: ['Apply before sleep, wear socks overnight.'],
        ),
        RemedyDetail(
          name: 'Banana Pulp Pack',
          benefit: 'Hydrates rough skin',
          ingredients: ['1 ripe banana'],
          steps: ['Mash and apply on heels for 20 mins.'],
        ),
      ],
    ),

// 53. Hair Greying
    Remedy(
      ailmentEn: 'Premature Greying',
      ailmentTe: 'జుట్టు తెల్లబడటం',
      remedies: [
        RemedyDetail(
          name: 'Curry Leaves Oil',
          benefit: 'Restores natural color and strengthens hair',
          ingredients: ['10 curry leaves', '3 tbsp coconut oil'],
          steps: ['Boil, cool, and massage scalp.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Rich in antioxidants for hair pigmentation',
          ingredients: ['30ml amla juice', '½ cup water'],
          steps: ['Drink daily morning.'],
        ),
      ],
    ),

// 54. Dry Lips
    Remedy(
      ailmentEn: 'Dry Lips',
      ailmentTe: 'పొడి పెదాలు',
      remedies: [
        RemedyDetail(
          name: 'Honey Balm',
          benefit: 'Moisturizes and heals cracks',
          ingredients: ['1 tsp honey', '1 drop ghee'],
          steps: ['Apply 3 times daily.'],
        ),
        RemedyDetail(
          name: 'Coconut Oil',
          benefit: 'Nourishes and softens lips',
          ingredients: ['Few drops coconut oil'],
          steps: ['Apply overnight.'],
        ),
      ],
    ),

// 55. Eye Redness
    Remedy(
      ailmentEn: 'Eye Redness',
      ailmentTe: 'కంటి ఎరుపు',
      remedies: [
        RemedyDetail(
          name: 'Cucumber Pads',
          benefit: 'Cools irritation and redness',
          ingredients: ['2 cucumber slices'],
          steps: ['Keep on eyes for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Rose Water',
          benefit: 'Natural coolant for eyes',
          ingredients: ['2 drops rose water'],
          steps: ['Apply twice daily.'],
        ),
      ],
    ),

// 56. Nose Congestion
    Remedy(
      ailmentEn: 'Nasal Congestion',
      ailmentTe: 'ముక్కు దిబ్బడ',
      remedies: [
        RemedyDetail(
          name: 'Steam Therapy',
          benefit: 'Opens nasal passages',
          ingredients: ['Hot water bowl', '2 drops eucalyptus oil'],
          steps: ['Inhale for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Ajwain Inhalation',
          benefit: 'Decongests sinuses naturally',
          ingredients: ['1 tsp ajwain seeds'],
          steps: ['Heat and inhale vapors.'],
        ),
      ],
    ),

// 57. Weak Liver
    Remedy(
      ailmentEn: 'Liver Weakness',
      ailmentTe: 'కాలేయం బలహీనత',
      remedies: [
        RemedyDetail(
          name: 'Beetroot Juice',
          benefit: 'Purifies liver and blood',
          ingredients: ['1 beetroot', '½ lemon'],
          steps: ['Blend and drink daily.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Juice',
          benefit: 'Detoxifies and cools liver',
          ingredients: ['2 tbsp aloe juice', '½ cup water'],
          steps: ['Drink before breakfast.'],
        ),
      ],
    ),

// 58. Low Energy
    Remedy(
      ailmentEn: 'Low Energy',
      ailmentTe: 'శక్తి లోపం',
      remedies: [
        RemedyDetail(
          name: 'Chyawanprash',
          benefit: 'Boosts vitality and immunity',
          ingredients: ['1 tsp chyawanprash'],
          steps: ['Eat daily morning.'],
        ),
        RemedyDetail(
          name: 'Date Almond Milk',
          benefit: 'Instant energy and nutrition',
          ingredients: ['3 dates', '1 cup milk', '5 almonds'],
          steps: ['Blend and drink warm.'],
        ),
      ],
    ),

// 59. Throat Infection
    Remedy(
      ailmentEn: 'Throat Infection',
      ailmentTe: 'గొంతు ఇన్ఫెక్షన్',
      remedies: [
        RemedyDetail(
          name: 'Turmeric Salt Gargle',
          benefit: 'Kills bacteria and soothes throat',
          ingredients: ['½ tsp salt', '¼ tsp turmeric', '1 glass warm water'],
          steps: ['Gargle twice daily.'],
        ),
        RemedyDetail(
          name: 'Tulsi Decoction',
          benefit: 'Reduces inflammation',
          ingredients: ['5 tulsi leaves', '1 inch ginger', '1 cup water'],
          steps: ['Boil and sip warm.'],
        ),
      ],
    ),

// 60. Morning Sickness
    Remedy(
      ailmentEn: 'Morning Sickness',
      ailmentTe: 'ఉదయం వికారం',
      remedies: [
        RemedyDetail(
          name: 'Lemon Water',
          benefit: 'Reduces nausea and acidity',
          ingredients: ['½ lemon', '1 glass water'],
          steps: ['Drink slowly on empty stomach.'],
        ),
        RemedyDetail(
          name: 'Ginger Candy',
          benefit: 'Prevents vomiting sensation',
          ingredients: ['Small ginger pieces', 'Honey'],
          steps: ['Chew whenever feeling nauseous.'],
        ),
      ],
    ),

// 61. Sunburn
    Remedy(
      ailmentEn: 'Sunburn',
      ailmentTe: 'సన్ బర్న్',
      remedies: [
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Soothes and heals burns',
          ingredients: ['Fresh aloe vera gel'],
          steps: ['Apply on affected skin twice daily.'],
        ),
        RemedyDetail(
          name: 'Cucumber Paste',
          benefit: 'Cools skin and reduces redness',
          ingredients: ['½ cucumber'],
          steps: ['Blend and apply 15 mins.'],
        ),
      ],
    ),

// 62. Weak Heart
    Remedy(
      ailmentEn: 'Weak Heart',
      ailmentTe: 'హృదయ బలహీనత',
      remedies: [
        RemedyDetail(
          name: 'Garlic Milk',
          benefit: 'Improves heart health',
          ingredients: ['2 garlic cloves', '1 cup milk'],
          steps: ['Boil and drink before bed.'],
        ),
        RemedyDetail(
          name: 'Amla Juice',
          benefit: 'Strengthens arteries',
          ingredients: ['30ml amla juice'],
          steps: ['Drink every morning.'],
        ),
      ],
    ),

// 63. Acne Scars
    Remedy(
      ailmentEn: 'Acne Scars',
      ailmentTe: 'మొటిమ మచ్చలు',
      remedies: [
        RemedyDetail(
          name: 'Lemon & Honey Mix',
          benefit: 'Lightens scars naturally',
          ingredients: ['1 tsp lemon juice', '1 tsp honey'],
          steps: ['Apply for 15 mins then rinse.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Heals scars and nourishes skin',
          ingredients: ['1 tbsp aloe gel'],
          steps: ['Apply daily overnight.'],
        ),
      ],
    ),

// 64. Swelling / Inflammation
    Remedy(
      ailmentEn: 'Swelling',
      ailmentTe: 'వాపు',
      remedies: [
        RemedyDetail(
          name: 'Turmeric Paste',
          benefit: 'Anti-inflammatory and healing',
          ingredients: ['½ tsp turmeric', 'Water'],
          steps: ['Apply as paste on swollen area.'],
        ),
        RemedyDetail(
          name: 'Cold Compress',
          benefit: 'Reduces pain and swelling',
          ingredients: ['Cold water cloth'],
          steps: ['Apply 10 mins thrice daily.'],
        ),
      ],
    ),

// 65. Heat Stroke
    Remedy(
      ailmentEn: 'Heat Stroke',
      ailmentTe: 'ఎండ దెబ్బ',
      remedies: [
        RemedyDetail(
          name: 'Buttermilk',
          benefit: 'Cools and hydrates body',
          ingredients: ['1 glass buttermilk', 'Pinch of salt'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Coriander Juice',
          benefit: 'Reduces body heat',
          ingredients: ['Handful coriander leaves'],
          steps: ['Extract juice and drink cool.'],
        ),
      ],
    ),

// 66. Weak Memory
    Remedy(
      ailmentEn: 'Weak Memory',
      ailmentTe: 'జ్ఞాపక శక్తి బలహీనత',
      remedies: [
        RemedyDetail(
          name: 'Brahmi Ghee',
          benefit: 'Nourishes brain cells',
          ingredients: ['1 tsp brahmi ghee'],
          steps: ['Consume daily with warm milk.'],
        ),
        RemedyDetail(
          name: 'Walnuts',
          benefit: 'Improves cognitive function',
          ingredients: ['2 walnuts'],
          steps: ['Eat daily morning.'],
        ),
      ],
    ),

// 67. Cough (Dry)
    Remedy(
      ailmentEn: 'Dry Cough',
      ailmentTe: 'పొడి దగ్గు',
      remedies: [
        RemedyDetail(
          name: 'Honey Ginger Juice',
          benefit: 'Soothes throat irritation',
          ingredients: ['1 tsp honey', '½ tsp ginger juice'],
          steps: ['Take twice daily.'],
        ),
        RemedyDetail(
          name: 'Steam Inhalation',
          benefit: 'Opens throat airways',
          ingredients: ['Hot water bowl'],
          steps: ['Inhale 5 mins morning and night.'],
        ),
      ],
    ),

// 68. Snoring
    Remedy(
      ailmentEn: 'Snoring',
      ailmentTe: 'ఘొంగు కొట్టడం',
      remedies: [
        RemedyDetail(
          name: 'Peppermint Oil Steam',
          benefit: 'Opens nasal passages',
          ingredients: ['Hot water', '2 drops peppermint oil'],
          steps: ['Inhale before sleep.'],
        ),
        RemedyDetail(
          name: 'Cardamom Milk',
          benefit: 'Reduces throat blockage',
          ingredients: ['2 cardamoms', '1 cup milk'],
          steps: ['Boil and drink before bed.'],
        ),
      ],
    ),

// 69. Weak Teeth
    Remedy(
      ailmentEn: 'Weak Teeth',
      ailmentTe: 'బలహీన పళ్లు',
      remedies: [
        RemedyDetail(
          name: 'Sesame Oil Pulling',
          benefit: 'Strengthens gums and teeth',
          ingredients: ['1 tbsp sesame oil'],
          steps: ['Swish in mouth 10 mins, then spit.'],
        ),
        RemedyDetail(
          name: 'Clove Oil',
          benefit: 'Prevents tooth decay',
          ingredients: ['1 drop clove oil'],
          steps: ['Apply on gums twice daily.'],
        ),
      ],
    ),

// 70. Muscle Cramps
    Remedy(
      ailmentEn: 'Muscle Cramps',
      ailmentTe: 'కండరాల నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Banana',
          benefit: 'Rich in potassium to relax muscles',
          ingredients: ['1 banana'],
          steps: ['Eat daily morning.'],
        ),
        RemedyDetail(
          name: 'Hot Compress',
          benefit: 'Relieves tight muscles',
          ingredients: ['Warm towel'],
          steps: ['Apply 10 mins on area.'],
        ),
      ],
    ),
    // 71. Allergies
    Remedy(
      ailmentEn: 'Allergies',
      ailmentTe: 'అలెర్జీలు',
      remedies: [
        RemedyDetail(
          name: 'Tulsi Tea',
          benefit: 'Clears sinuses and boosts immunity',
          ingredients: ['5 tulsi leaves', '1 cup water'],
          steps: ['Boil and sip twice daily.'],
        ),
        RemedyDetail(
          name: 'Turmeric Honey Mix',
          benefit: 'Reduces allergic inflammation',
          ingredients: ['1 tsp turmeric', '1 tsp honey'],
          steps: ['Take once daily on empty stomach.'],
        ),
      ],
    ),

// 72. Heartburn
    Remedy(
      ailmentEn: 'Heartburn',
      ailmentTe: 'అగ్నిమాంద్యం',
      remedies: [
        RemedyDetail(
          name: 'Cold Milk',
          benefit: 'Neutralizes excess stomach acid',
          ingredients: ['1 glass cold milk'],
          steps: ['Drink when heartburn occurs.'],
        ),
        RemedyDetail(
          name: 'Jeera Water',
          benefit: 'Improves digestion and reduces acidity',
          ingredients: ['1 tsp cumin seeds', '1 glass water'],
          steps: ['Boil and sip warm.'],
        ),
      ],
    ),

// 73. Low Blood Pressure
    Remedy(
      ailmentEn: 'Low Blood Pressure',
      ailmentTe: 'తక్కువ రక్తపోటు',
      remedies: [
        RemedyDetail(
          name: 'Salt Lemon Water',
          benefit: 'Increases sodium levels naturally',
          ingredients: ['½ lemon', 'Pinch of salt', '1 glass water'],
          steps: ['Drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Raisins Soak',
          benefit: 'Improves blood volume and pressure',
          ingredients: ['10 raisins', '1 glass water'],
          steps: ['Soak overnight and eat in morning.'],
        ),
      ],
    ),

// 74. Thyroid Imbalance
    Remedy(
      ailmentEn: 'Thyroid Imbalance',
      ailmentTe: 'థైరాయిడ్ అసమతుల్యత',
      remedies: [
        RemedyDetail(
          name: 'Coriander Water',
          benefit: 'Balances thyroid hormones',
          ingredients: ['1 tsp coriander seeds', '1 glass water'],
          steps: ['Boil, cool, and drink morning.'],
        ),
        RemedyDetail(
          name: 'Ashwagandha Milk',
          benefit: 'Supports hormonal balance',
          ingredients: ['1 tsp ashwagandha', '1 cup milk'],
          steps: ['Drink before bed.'],
        ),
      ],
    ),

// 75. Weak Immunity (Child)
    Remedy(
      ailmentEn: 'Weak Immunity (Child)',
      ailmentTe: 'పిల్లల రోగనిరోధక శక్తి తక్కువ',
      remedies: [
        RemedyDetail(
          name: 'Chyawanprash',
          benefit: 'Improves child’s immune system',
          ingredients: ['1 tsp chyawanprash'],
          steps: ['Take daily morning with milk.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Antibacterial and strengthening',
          ingredients: ['1 cup milk', '¼ tsp turmeric'],
          steps: ['Drink warm before bed.'],
        ),
      ],
    ),

// 76. Psoriasis
    Remedy(
      ailmentEn: 'Psoriasis',
      ailmentTe: 'సోరియాసిస్',
      remedies: [
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Reduces itching and flaking',
          ingredients: ['1 tbsp aloe gel'],
          steps: ['Apply twice daily.'],
        ),
        RemedyDetail(
          name: 'Neem Leaf Paste',
          benefit: 'Detoxifies skin',
          ingredients: ['10 neem leaves'],
          steps: ['Grind and apply 20 mins.'],
        ),
      ],
    ),

// 77. Sinus Headache
    Remedy(
      ailmentEn: 'Sinus Headache',
      ailmentTe: 'సైనస్ తలనొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Eucalyptus Steam',
          benefit: 'Clears sinus blockage',
          ingredients: ['2 drops eucalyptus oil', 'Hot water bowl'],
          steps: ['Inhale for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Relieves pressure and pain',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and sip warm.'],
        ),
      ],
    ),

// 78. Ear Ringing (Tinnitus)
    Remedy(
      ailmentEn: 'Tinnitus',
      ailmentTe: 'చెవి మోగడం',
      remedies: [
        RemedyDetail(
          name: 'Garlic Oil Drops',
          benefit: 'Improves circulation in ear canal',
          ingredients: ['2 garlic cloves', '1 tsp sesame oil'],
          steps: ['Warm and apply 2 drops in ear.'],
        ),
        RemedyDetail(
          name: 'Ginkgo Biloba Tea',
          benefit: 'Improves nerve function in ears',
          ingredients: ['1 tsp ginkgo leaves', '1 cup water'],
          steps: ['Boil and sip once daily.'],
        ),
      ],
    ),

// 79. Back Stiffness
    Remedy(
      ailmentEn: 'Back Stiffness',
      ailmentTe: 'వెన్ను కఠినత',
      remedies: [
        RemedyDetail(
          name: 'Castor Oil Massage',
          benefit: 'Relaxes tight muscles',
          ingredients: ['2 tsp castor oil'],
          steps: ['Warm and massage for 10 mins.'],
        ),
        RemedyDetail(
          name: 'Gentle Yoga',
          benefit: 'Increases flexibility',
          ingredients: ['Cat-Cow pose', 'Cobra pose'],
          steps: ['Practice daily morning.'],
        ),
      ],
    ),

// 80. Loss of Appetite
    Remedy(
      ailmentEn: 'Loss of Appetite',
      ailmentTe: 'ఆహారం తినాలనిపించకపోవడం',
      remedies: [
        RemedyDetail(
          name: 'Ginger Lemon Juice',
          benefit: 'Stimulates hunger and digestion',
          ingredients: ['½ inch ginger', '½ lemon'],
          steps: ['Mix and consume before meals.'],
        ),
        RemedyDetail(
          name: 'Pomegranate Juice',
          benefit: 'Enhances taste and appetite',
          ingredients: ['1 pomegranate'],
          steps: ['Juice and drink fresh.'],
        ),
      ],
    ),

// 81. Obesity (Extended)
    Remedy(
      ailmentEn: 'Obesity (Extended)',
      ailmentTe: 'అధిక బరువు',
      remedies: [
        RemedyDetail(
          name: 'Triphala Water',
          benefit: 'Flushes toxins and aids weight loss',
          ingredients: ['½ tsp triphala powder', '1 glass water'],
          steps: ['Drink before bed.'],
        ),
        RemedyDetail(
          name: 'Cinnamon Honey Tea',
          benefit: 'Improves fat metabolism',
          ingredients: ['½ tsp cinnamon', '1 tsp honey', '1 cup warm water'],
          steps: ['Drink early morning.'],
        ),
      ],
    ),

// 82. Dry Eyes
    Remedy(
      ailmentEn: 'Dry Eyes',
      ailmentTe: 'కంటి పొడితనం',
      remedies: [
        RemedyDetail(
          name: 'Rose Water Drops',
          benefit: 'Refreshes eyes and adds moisture',
          ingredients: ['2 drops rose water'],
          steps: ['Apply before bed.'],
        ),
        RemedyDetail(
          name: 'Blinking Exercise',
          benefit: 'Improves tear production',
          ingredients: ['5 minutes focus time'],
          steps: ['Blink rapidly for 20 seconds.'],
        ),
      ],
    ),

// 83. Weak Joints
    Remedy(
      ailmentEn: 'Weak Joints',
      ailmentTe: 'కీళ్ళ బలహీనత',
      remedies: [
        RemedyDetail(
          name: 'Sesame Oil Massage',
          benefit: 'Strengthens joint flexibility',
          ingredients: ['2 tsp sesame oil'],
          steps: ['Warm and apply daily.'],
        ),
        RemedyDetail(
          name: 'Turmeric Milk',
          benefit: 'Reduces joint inflammation',
          ingredients: ['1 cup milk', '½ tsp turmeric'],
          steps: ['Drink before bed.'],
        ),
      ],
    ),

// 84. Swollen Feet
    Remedy(
      ailmentEn: 'Swollen Feet',
      ailmentTe: 'కాళ్ళ వాపు',
      remedies: [
        RemedyDetail(
          name: 'Epsom Salt Soak',
          benefit: 'Relieves swelling and fatigue',
          ingredients: ['½ cup Epsom salt', 'Warm water tub'],
          steps: ['Soak for 15 mins.'],
        ),
        RemedyDetail(
          name: 'Coriander Water',
          benefit: 'Flushes extra fluids',
          ingredients: ['1 tsp coriander seeds', '1 cup water'],
          steps: ['Boil and sip daily.'],
        ),
      ],
    ),

// 85. Frequent Cold
    Remedy(
      ailmentEn: 'Frequent Cold',
      ailmentTe: 'తరచు జలుబు',
      remedies: [
        RemedyDetail(
          name: 'Tulsi Kadha',
          benefit: 'Boosts immunity naturally',
          ingredients: ['5 tulsi leaves', '1 inch ginger', '½ tsp black pepper'],
          steps: ['Boil and drink daily.'],
        ),
        RemedyDetail(
          name: 'Steam Inhalation',
          benefit: 'Clears congestion',
          ingredients: ['Hot water bowl'],
          steps: ['Inhale twice daily.'],
        ),
      ],
    ),

// 86. Low Libido
    Remedy(
      ailmentEn: 'Low Libido',
      ailmentTe: 'లైంగిక ఆసక్తి తక్కువ',
      remedies: [
        RemedyDetail(
          name: 'Ashwagandha Milk',
          benefit: 'Improves vitality',
          ingredients: ['1 tsp ashwagandha', '1 cup milk'],
          steps: ['Drink before bed.'],
        ),
        RemedyDetail(
          name: 'Dates with Ghee',
          benefit: 'Increases stamina',
          ingredients: ['3 dates', '½ tsp ghee'],
          steps: ['Eat every morning.'],
        ),
      ],
    ),

// 87. Wounds
    Remedy(
      ailmentEn: 'Wounds',
      ailmentTe: 'గాయాలు',
      remedies: [
        RemedyDetail(
          name: 'Turmeric Paste',
          benefit: 'Antiseptic and healing',
          ingredients: ['½ tsp turmeric', 'Water'],
          steps: ['Apply to wound twice daily.'],
        ),
        RemedyDetail(
          name: 'Aloe Vera Gel',
          benefit: 'Speeds skin recovery',
          ingredients: ['1 tbsp aloe gel'],
          steps: ['Apply directly.'],
        ),
      ],
    ),

// 88. Bad Breath
    Remedy(
      ailmentEn: 'Bad Breath',
      ailmentTe: 'దుర్వాసన',
      remedies: [
        RemedyDetail(
          name: 'Fennel Seeds',
          benefit: 'Freshens breath instantly',
          ingredients: ['1 tsp fennel seeds'],
          steps: ['Chew after meals.'],
        ),
        RemedyDetail(
          name: 'Salt Water Gargle',
          benefit: 'Cleans mouth and kills bacteria',
          ingredients: ['½ tsp salt', '1 glass warm water'],
          steps: ['Gargle daily.'],
        ),
      ],
    ),

// 89. Brittle Hair
    Remedy(
      ailmentEn: 'Brittle Hair',
      ailmentTe: 'జుట్టు సులభంగా విరగడం',
      remedies: [
        RemedyDetail(
          name: 'Coconut Oil Massage',
          benefit: 'Deep conditions dry hair',
          ingredients: ['2 tbsp coconut oil'],
          steps: ['Massage before washing hair.'],
        ),
        RemedyDetail(
          name: 'Egg Mask',
          benefit: 'Adds protein and shine',
          ingredients: ['1 egg', '2 tsp curd'],
          steps: ['Apply 20 mins before bath.'],
        ),
      ],
    ),

// 90. Asthma (Extended)
    Remedy(
      ailmentEn: 'Asthma (Extended)',
      ailmentTe: 'ఆస్తమా',
      remedies: [
        RemedyDetail(
          name: 'Tulsi Ginger Decoction',
          benefit: 'Opens airways and reduces mucus',
          ingredients: ['5 tulsi leaves', '1 inch ginger'],
          steps: ['Boil and sip twice daily.'],
        ),
        RemedyDetail(
          name: 'Steam Therapy',
          benefit: 'Eases breathing difficulty',
          ingredients: ['Hot water bowl'],
          steps: ['Inhale twice daily.'],
        ),
      ],
    ),

// 91. Dry Throat
    Remedy(
      ailmentEn: 'Dry Throat',
      ailmentTe: 'గొంతు పొడితనం',
      remedies: [
        RemedyDetail(
          name: 'Honey Water',
          benefit: 'Lubricates throat',
          ingredients: ['1 tsp honey', '1 cup warm water'],
          steps: ['Sip slowly.'],
        ),
      ],
    ),

// 92. Low Hemoglobin
    Remedy(
      ailmentEn: 'Low Hemoglobin',
      ailmentTe: 'రక్తహీనత',
      remedies: [
        RemedyDetail(
          name: 'Beetroot Juice',
          benefit: 'Increases blood count',
          ingredients: ['1 beetroot', '½ apple'],
          steps: ['Blend and drink daily.'],
        ),
        RemedyDetail(
          name: 'Jaggery Water',
          benefit: 'Iron-rich tonic',
          ingredients: ['1 tsp jaggery', '1 glass water'],
          steps: ['Drink daily.'],
        ),
      ],
    ),

// 93. Indigestion (Extended)
    Remedy(
      ailmentEn: 'Indigestion (Extended)',
      ailmentTe: 'అజీర్ణం',
      remedies: [
        RemedyDetail(
          name: 'Lemon Salt Mix',
          benefit: 'Stimulates digestion',
          ingredients: ['½ lemon', 'Pinch of rock salt'],
          steps: ['Consume before meals.'],
        ),
        RemedyDetail(
          name: 'Ginger Tea',
          benefit: 'Eases bloating',
          ingredients: ['1 inch ginger', '1 cup water'],
          steps: ['Boil and drink after meals.'],
        ),
      ],
    ),

// 94. Eye Puffiness
    Remedy(
      ailmentEn: 'Puffy Eyes',
      ailmentTe: 'కంటి ఊబ్బు',
      remedies: [
        RemedyDetail(
          name: 'Cold Tea Bags',
          benefit: 'Tightens skin and reduces puffiness',
          ingredients: ['2 used tea bags'],
          steps: ['Chill and place on eyes 10 mins.'],
        ),
      ],
    ),

// 95. Chapped Skin
    Remedy(
      ailmentEn: 'Chapped Skin',
      ailmentTe: 'పొడి చర్మం',
      remedies: [
        RemedyDetail(
          name: 'Coconut Milk Bath',
          benefit: 'Hydrates dry skin',
          ingredients: ['½ cup coconut milk'],
          steps: ['Add to bath water.'],
        ),
        RemedyDetail(
          name: 'Honey Olive Mask',
          benefit: 'Softens and nourishes skin',
          ingredients: ['1 tsp honey', '1 tsp olive oil'],
          steps: ['Apply for 15 mins.'],
        ),
      ],
    ),

// 96. Stomach Pain
    Remedy(
      ailmentEn: 'Stomach Pain',
      ailmentTe: 'కడుపు నొప్పి',
      remedies: [
        RemedyDetail(
          name: 'Jeera Ajwain Tea',
          benefit: 'Relieves stomach cramps',
          ingredients: ['½ tsp cumin', '½ tsp ajwain', '1 cup water'],
          steps: ['Boil and sip warm.'],
        ),
        RemedyDetail(
          name: 'Peppermint Tea',
          benefit: 'Reduces abdominal spasms',
          ingredients: ['1 tsp peppermint', '1 cup water'],
          steps: ['Steep for 5 mins and drink.'],
        ),
      ],
    ),

// 97. High Fever
    Remedy(
      ailmentEn: 'High Fever',
      ailmentTe: 'తీవ్ర జ్వరం',
      remedies: [
        RemedyDetail(
          name: 'Coriander Tea',
          benefit: 'Reduces body heat',
          ingredients: ['1 tsp coriander seeds', '1 cup water'],
          steps: ['Boil and drink twice daily.'],
        ),
        RemedyDetail(
          name: 'Cool Towel Compress',
          benefit: 'Brings temperature down',
          ingredients: ['Cool water towel'],
          steps: ['Apply to forehead 10 mins.'],
        ),
      ],
    ),

// 98. Dizziness
    Remedy(
      ailmentEn: 'Dizziness',
      ailmentTe: 'తల తిరుగుడు',
      remedies: [
        RemedyDetail(
          name: 'Ginger Lemon Water',
          benefit: 'Improves blood flow to brain',
          ingredients: ['1 tsp ginger juice', '½ lemon', '1 glass water'],
          steps: ['Drink slowly.'],
        ),
        RemedyDetail(
          name: 'Buttermilk',
          benefit: 'Prevents dehydration-related dizziness',
          ingredients: ['1 glass buttermilk'],
          steps: ['Drink once daily.'],
        ),
      ],
    ),

// 99. Weak Lungs
    Remedy(
      ailmentEn: 'Weak Lungs',
      ailmentTe: 'బలహీన ఊపిరితిత్తులు',
      remedies: [
        RemedyDetail(
          name: 'Tulsi Decoction',
          benefit: 'Strengthens respiratory system',
          ingredients: ['5 tulsi leaves', '1 inch ginger', '1 cup water'],
          steps: ['Boil and sip daily.'],
        ),
        RemedyDetail(
          name: 'Steam Therapy',
          benefit: 'Cleans lungs and nasal passages',
          ingredients: ['Hot water bowl'],
          steps: ['Inhale 10 mins.'],
        ),
      ],
    ),

// 100. Weak Mind / Fatigue
    Remedy(
      ailmentEn: 'Mental Fatigue',
      ailmentTe: 'మానసిక అలసట',
      remedies: [
        RemedyDetail(
          name: 'Brahmi Tea',
          benefit: 'Sharpens mind and reduces fatigue',
          ingredients: ['1 tsp brahmi', '1 cup water'],
          steps: ['Boil and drink morning.'],
        ),
        RemedyDetail(
          name: 'Meditation',
          benefit: 'Calms mind and restores focus',
          ingredients: ['5–10 minutes'],
          steps: ['Close eyes, breathe slowly, relax.'],
        ),
      ],
    ),


  ];

  @override
  Widget build(BuildContext context) {
    final search = searchController.text.toLowerCase().trim();

    final filteredList = remediesList.where((r) {
      final ailment = r.ailmentEn.toLowerCase();
      final te = r.ailmentTe.toLowerCase();
      return ailment.contains(search) || te.contains(search);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5FDF7),
      appBar: AppBar(
        title: Text(widget.showTelugu ? 'చికిత్సలు' : 'Ayurvedic Remedies'),
        backgroundColor: Colors.green.shade700,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            tooltip: 'Favorites',
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Search
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search ailments (e.g., fever, cough)...',
                prefixIcon: const Icon(Icons.search, color: Colors.green),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ),

          // 🌿 Remedies List
          Expanded(
            child: filteredList.isEmpty
                ? const Center(
              child: Text(
                '🌿 No remedies found.\nTry another ailment.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
                : ListView.builder(
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final ailment = filteredList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                    elevation: 3,
                    child: ExpansionTile(
                      iconColor: Colors.green,
                      collapsedIconColor: Colors.green.shade800,
                      title: Text(
                        widget.showTelugu
                            ? ailment.ailmentTe
                            : ailment.ailmentEn,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      children: ailment.remedies.map((RemedyDetail rem) {
                        final isFav = favManager.isFavorite(rem.name);
                        return ListTile(
                          title: Text(
                            rem.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          subtitle: Text(
                            '✨ ${rem.benefit}',
                            style:
                            const TextStyle(color: Colors.green),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // ❤️ Instant favorite toggle
                              IconButton(
                                icon: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFav
                                      ? Colors.pinkAccent
                                      : Colors.grey,
                                ),
                                tooltip: 'Add to Favorites',
                                onPressed: () {
                                  setState(() {
                                    favManager.toggleFavorite(rem.name);
                                  });
                                },
                              ),
                              // ℹ️ Info
                              IconButton(
                                icon: const Icon(
                                    Icons.info_outline,
                                    color: Colors.teal),
                                tooltip: 'View Details',
                                onPressed: () =>
                                    _showRemedyDetails(context, rem),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 🪷 Remedy Details Dialog
  void _showRemedyDetails(BuildContext context, RemedyDetail rem) {
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setStateDialog) {
          final isFav = favManager.isFavorite(rem.name);
          return AlertDialog(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(rem.name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('✨ ${rem.benefit}',
                      style: const TextStyle(color: Colors.green)),
                  const SizedBox(height: 10),
                  const Text('🧂 Ingredients:',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.teal)),
                  const SizedBox(height: 4),
                  ...rem.ingredients.map((i) => Text('• $i')),
                  const SizedBox(height: 10),
                  const Text('🪷 Preparation:',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.teal)),
                  const SizedBox(height: 4),
                  ...rem.steps
                      .asMap()
                      .entries
                      .map((e) => Text('${e.key + 1}. ${e.value}')),
                  if (rem.principle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text('📖 ${rem.principle}',
                          style:
                          const TextStyle(color: Colors.brown, height: 1.4)),
                    ),
                ],
              ),
            ),
            actions: [
              // ❤️ Heart toggle — updates instantly in both pages
              IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.pinkAccent,
                ),
                tooltip: 'Add to Favorites',
                onPressed: () {
                  favManager.toggleFavorite(rem.name);
                  setState(() {}); // refresh Remedies page
                  setStateDialog(() {}); // refresh dialog
                },
              ),
              IconButton(
                icon: Icon(
                  isTried(rem.name)
                      ? Icons.check_box
                      : Icons.check_box_outline_blank,
                  color: Colors.green,
                ),
                tooltip: 'Mark as Tried',
                onPressed: () {
                  markAsTried(rem.name);
                  setStateDialog(() {});
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.emoji_emotions,
                  color: isWorked(rem.name) ? Colors.orange : Colors.grey,
                ),
                tooltip: 'Worked for Me',
                onPressed: () {
                  markAsWorked(rem.name);
                  setStateDialog(() {});
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
