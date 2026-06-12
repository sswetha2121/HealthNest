import 'package:flutter/material.dart';

class Remedy {
  final String title;
  final String ingredients;
  final String method;

  Remedy({
    required this.title,
    required this.ingredients,
    required this.method,
  });
}

class SkincarePage extends StatefulWidget {
  const SkincarePage({Key? key}) : super(key: key);

  @override
  State<SkincarePage> createState() => _SkincarePageState();
}

class _SkincarePageState extends State<SkincarePage> {
  String selectedProblem = 'All';
  String searchQuery = '';

  final List<String> skinProblems = [
    'All',
    'Pimples',
    'Dryness',
    'Pigmentation',
    'Wrinkles',
    'Dark Circles',
    'Blackheads',
    'Sun Tan',
    'Open Pores',
    'Oily Skin Control',
    'Sensitive Skin',
    'Dullness',
  ];

  // 🌿 Remedies database (same content as your current version)
  final Map<String, List<Remedy>> allRemedies = {
    // 🌿 PIMPLES
    'Pimples': [
      Remedy(
        title: 'Aloe Vera & Turmeric Mask',
        ingredients: 'Aloe vera gel, turmeric powder',
        method:
        'Mix 1 tbsp aloe vera with a pinch of turmeric. Apply for 15 minutes and rinse.',
      ),
      Remedy(
        title: 'Neem & Honey Paste',
        ingredients: 'Fresh neem leaves, honey',
        method:
        'Grind neem leaves and mix with honey. Apply twice weekly to reduce pimples.',
      ),
      Remedy(
        title: 'Tea Tree Spot Treatment',
        ingredients: 'Tea tree oil, carrier oil',
        method:
        'Dilute tea tree oil with coconut oil and apply directly to acne spots.',
      ),
      Remedy(
        title: 'Multani Mitti Pack',
        ingredients: 'Fuller’s earth, rose water',
        method:
        'Mix and apply as a face mask once a week to absorb excess oil and clear pores.',
      ),
      Remedy(
        title: 'Green Tea Toner',
        ingredients: 'Green tea, spray bottle',
        method:
        'Brew green tea, cool, and spray on face twice daily to soothe inflammation.',
      ),
      Remedy(
        title: 'Apple Cider Vinegar Toner',
        ingredients: 'ACV, water (1:3)',
        method:
        'Use a cotton pad to apply diluted ACV after cleansing to balance pH.',
      ),
      Remedy(
        title: 'Niacinamide Serum',
        ingredients: 'Niacinamide 5% serum',
        method:
        'Apply daily at night to reduce sebum and prevent acne breakouts.',
      ),
      Remedy(
        title: 'Sandalwood Pack',
        ingredients: 'Sandalwood powder, rose water',
        method:
        'Apply paste on affected areas and wash after 20 minutes for cooling relief.',
      ),
      Remedy(
        title: 'Tomato Juice Dab',
        ingredients: 'Fresh tomato juice',
        method:
        'Dab gently on pimples to shrink pores and fade acne marks naturally.',
      ),
      Remedy(
        title: 'Ice Compress',
        ingredients: 'Ice cubes wrapped in cloth',
        method:
        'Press gently on pimples for 1–2 minutes to reduce swelling and redness.',
      ),
      Remedy(
        title: 'Cinnamon & Honey Mask',
        ingredients: 'Cinnamon powder, honey',
        method:
        'Mix and apply as antibacterial mask once a week for clearer skin.',
      ),
      Remedy(
        title: 'Cucumber Paste',
        ingredients: 'Grated cucumber',
        method:
        'Apply for 15 mins to soothe and cool irritated acne-prone skin.',
      ),
      Remedy(
        title: 'Lemon Dab',
        ingredients: 'Fresh lemon juice, cotton swab',
        method:
        'Apply gently on spots and rinse after 10 minutes. Use only if skin isn’t sensitive.',
      ),
      Remedy(
        title: 'Amla Juice Pack',
        ingredients: 'Amla (Indian gooseberry) juice',
        method: 'Apply 10 mins to reduce inflammation and lighten acne scars.',
      ),
    ],

    // 💧 DRYNESS
    'Dryness': [
      Remedy(
        title: 'Coconut Oil Moisture Mask',
        ingredients: 'Cold-pressed coconut oil',
        method:
        'Massage 2–3 drops gently at night before bed for deep hydration.',
      ),
      Remedy(
        title: 'Honey & Milk Mask',
        ingredients: 'Honey, raw milk',
        method: 'Mix equal parts and apply for 15 mins to restore skin moisture.',
      ),
      Remedy(
        title: 'Oatmeal Scrub',
        ingredients: 'Ground oats, yogurt',
        method:
        'Exfoliate gently once weekly to remove dry flakes and nourish skin.',
      ),
      Remedy(
        title: 'Shea Butter Balm',
        ingredients: 'Pure shea butter',
        method:
        'Use daily after shower on face and body for intense hydration.',
      ),
      Remedy(
        title: 'Aloe & Glycerin Blend',
        ingredients: 'Aloe vera gel, glycerin',
        method:
        'Apply a mix of 2 parts aloe and 1 part glycerin for all-day softness.',
      ),
      Remedy(
        title: 'Banana & Honey Mask',
        ingredients: 'Ripe banana, honey',
        method:
        'Mash banana with honey and apply 20 mins for deep nourishment.',
      ),
      Remedy(
        title: 'Avocado Cream Pack',
        ingredients: 'Mashed avocado, yogurt',
        method:
        'Blend and apply on dry patches for 15 mins. Rich in Vitamin E & fats.',
      ),
      Remedy(
        title: 'Rose Water Mist',
        ingredients: 'Pure rose water',
        method:
        'Spray frequently to refresh and hydrate your face during the day.',
      ),
      Remedy(
        title: 'Olive Oil Massage',
        ingredients: 'Extra virgin olive oil',
        method: 'Massage gently before bedtime to lock in moisture.',
      ),
      Remedy(
        title: 'Cucumber Gel',
        ingredients: 'Blended cucumber pulp',
        method:
        'Apply chilled cucumber gel to restore lost hydration after sun exposure.',
      ),
    ],

    // ☀️ PIGMENTATION
    'Pigmentation': [
      Remedy(
        title: 'Lemon & Honey Brightener',
        ingredients: 'Lemon juice, honey',
        method:
        'Mix 1 tsp lemon juice with 1 tsp honey. Apply for 10 mins weekly.',
      ),
      Remedy(
        title: 'Aloe Vera Gel',
        ingredients: 'Fresh aloe vera leaf gel',
        method: 'Apply daily to even skin tone and fade dark spots naturally.',
      ),
      Remedy(
        title: 'Papaya Enzyme Mask',
        ingredients: 'Ripe papaya pulp',
        method:
        'Apply pulp to face for 15 mins, then rinse. Promotes glow and fades marks.',
      ),
      Remedy(
        title: 'Vitamin C Serum',
        ingredients: 'Vitamin C serum (L-Ascorbic Acid)',
        method: 'Apply every morning before sunscreen to reduce pigmentation.',
      ),
      Remedy(
        title: 'Potato Juice Pack',
        ingredients: 'Raw potato juice, cotton pad',
        method:
        'Apply daily for 10 mins to lighten dark spots and hyperpigmentation.',
      ),
      Remedy(
        title: 'Turmeric & Yogurt Mask',
        ingredients: 'Turmeric powder, yogurt',
        method:
        'Apply paste for 15 mins weekly to naturally brighten and even skin tone.',
      ),
      Remedy(
        title: 'Tomato & Oat Scrub',
        ingredients: 'Tomato pulp, oatmeal powder',
        method: 'Rub gently to exfoliate and remove dead pigmented cells.',
      ),
      Remedy(
        title: 'Licorice Extract Mask',
        ingredients: 'Licorice powder, rose water',
        method:
        'Mix and apply 15 mins to reduce melanin and dark spots gradually.',
      ),
      Remedy(
        title: 'Rice Flour & Milk Pack',
        ingredients: 'Rice flour, milk',
        method:
        'Apply for 20 mins to lighten tan and brighten dull skin tone naturally.',
      ),
      Remedy(
        title: 'Cucumber & Lemon Juice',
        ingredients: 'Cucumber juice, few drops of lemon',
        method:
        'Apply for 10 mins to soothe skin and reduce uneven pigmentation.',
      ),
    ],

    // 🌼 WRINKLES
    'Wrinkles': [
      Remedy(
        title: 'Aloe Vera Gel Massage',
        ingredients: 'Fresh aloe vera',
        method:
        'Massage gently daily to boost collagen and smoothen wrinkles.',
      ),
      Remedy(
        title: 'Egg White Mask',
        ingredients: '1 egg white',
        method:
        'Apply thin layer to face, let dry, rinse. Tightens skin instantly.',
      ),
      Remedy(
        title: 'Olive Oil Night Routine',
        ingredients: 'Extra virgin olive oil',
        method:
        'Massage a few drops before bed for nourishment and elasticity.',
      ),
      Remedy(
        title: 'Banana Anti-Aging Mask',
        ingredients: 'Mashed banana, honey',
        method:
        'Apply 20 mins weekly. Rich in antioxidants that soften fine lines.',
      ),
      Remedy(
        title: 'Avocado & Vitamin E Blend',
        ingredients: 'Avocado, Vitamin E capsule oil',
        method:
        'Mash together and apply 15 mins. Excellent hydration for mature skin.',
      ),
      Remedy(
        title: 'Coconut Oil & Aloe Cream',
        ingredients: 'Coconut oil, aloe vera gel',
        method:
        'Blend and apply before sleep to smooth out fine lines naturally.',
      ),
      Remedy(
        title: 'Rosehip Oil Serum',
        ingredients: 'Rosehip essential oil',
        method:
        'Use 2 drops every night after cleansing for firmness and glow.',
      ),
      Remedy(
        title: 'Cucumber & Yogurt Pack',
        ingredients: 'Cucumber juice, yogurt',
        method:
        'Apply for 15 mins weekly to tighten skin and cool tired areas.',
      ),
      Remedy(
        title: 'Green Tea Ice Massage',
        ingredients: 'Frozen green tea cubes',
        method:
        'Massage gently to boost circulation and reduce puffiness/fine lines.',
      ),
    ],

    // 💤 DARK CIRCLES
    'Dark Circles': [
      Remedy(
        title: 'Cucumber Slice Therapy',
        ingredients: 'Cucumber slices',
        method: 'Place chilled cucumber slices on eyes for 15 minutes daily.',
      ),
      Remedy(
        title: 'Potato Juice Pack',
        ingredients: 'Raw potato juice, cotton pads',
        method:
        'Dip cotton pads and place on eyes for 10 mins to reduce dark tone.',
      ),
      Remedy(
        title: 'Aloe Vera Eye Gel',
        ingredients: 'Aloe vera gel, vitamin E drop',
        method:
        'Apply before bed to reduce pigmentation and hydrate under eyes.',
      ),
      Remedy(
        title: 'Cold Milk Compress',
        ingredients: 'Chilled raw milk, cotton pads',
        method:
        'Dip pads and apply 10 mins daily to lighten dark circles and relax eyes.',
      ),
      Remedy(
        title: 'Almond Oil Massage',
        ingredients: 'Pure almond oil',
        method:
        'Massage gently under eyes before sleep to improve blood flow and lighten tone.',
      ),
      Remedy(
        title: 'Green Tea Bags',
        ingredients: 'Used green tea bags (chilled)',
        method:
        'Place on eyes for 10 mins daily to reduce puffiness and discoloration.',
      ),
      Remedy(
        title: 'Turmeric & Yogurt Paste',
        ingredients: 'Pinch of turmeric, yogurt',
        method:
        'Apply gently under eyes for 5 mins, rinse with cool water for brightening.',
      ),
      Remedy(
        title: 'Rose Water Cotton Pads',
        ingredients: 'Chilled rose water',
        method:
        'Soak pads and place on eyes for 10 mins to refresh and tone skin.',
      ),
    ],

    // ⚫ BLACKHEADS
    'Blackheads': [
      Remedy(
        title: 'Baking Soda Scrub',
        ingredients: '1 tsp baking soda, water',
        method:
        'Gently scrub nose area to unclog pores twice a week (avoid sensitive skin).',
      ),
      Remedy(
        title: 'Charcoal Mask',
        ingredients: 'Activated charcoal, clay, water',
        method:
        'Apply on T-zone, leave for 10 mins, and peel off gently to remove blackheads.',
      ),
      Remedy(
        title: 'Lemon & Sugar Scrub',
        ingredients: 'Lemon juice, sugar',
        method:
        'Rub lightly around nose and chin to clean clogged pores naturally.',
      ),
      Remedy(
        title: 'Honey & Cinnamon Strip',
        ingredients: 'Honey, cinnamon powder',
        method:
        'Apply thin layer, place strip, peel after drying for blackhead removal.',
      ),
      Remedy(
        title: 'Egg White Peel Mask',
        ingredients: 'Egg white, tissue paper',
        method:
        'Apply layer of egg white, place tissue, peel off after drying for clear pores.',
      ),
      Remedy(
        title: 'Clay Mask',
        ingredients: 'Multani mitti or bentonite clay',
        method:
        'Apply weekly to draw out impurities and excess sebum from pores.',
      ),
      Remedy(
        title: 'Steam & Exfoliate',
        ingredients: 'Hot water steam, gentle scrub',
        method:
        'Steam 5 mins to open pores, then use mild scrub to remove blackheads safely.',
      ),
      Remedy(
        title: 'Aloe Vera Gel Rub',
        ingredients: 'Aloe vera gel',
        method:
        'Rub gently daily to prevent new blackheads by keeping pores clean.',
      ),
    ],
    // ☀️ SUN TAN
    'Sun Tan': [
      Remedy(
        title: 'Tomato & Yogurt Pack',
        ingredients: 'Tomato pulp, plain yogurt',
        method:
        'Mix and apply for 20 minutes. Tomato lightens tan, yogurt cools and soothes.',
      ),
      Remedy(
        title: 'Aloe Vera & Lemon Gel',
        ingredients: 'Aloe vera gel, few drops of lemon juice',
        method:
        'Apply daily at night to remove sun tan and restore skin tone naturally.',
      ),
      Remedy(
        title: 'Cucumber & Rose Water Mask',
        ingredients: 'Cucumber juice, rose water',
        method:
        'Apply chilled mix for 15 minutes to reduce heat and calm sunburns.',
      ),
      Remedy(
        title: 'Gram Flour & Turmeric Pack',
        ingredients: 'Gram flour (besan), turmeric, milk',
        method:
        'Apply paste 3 times a week to remove tan and improve complexion.',
      ),
      Remedy(
        title: 'Papaya & Honey Massage',
        ingredients: 'Ripe papaya, honey',
        method:
        'Rub gently in circular motion to exfoliate dead tan layers and nourish skin.',
      ),
      Remedy(
        title: 'Potato Juice Rub',
        ingredients: 'Raw potato juice',
        method:
        'Apply for 15 mins daily to lighten dark patches caused by sun exposure.',
      ),
      Remedy(
        title: 'Orange Peel Scrub',
        ingredients: 'Orange peel powder, rose water',
        method:
        'Apply as mild scrub to remove tan and add glow once weekly.',
      ),
      Remedy(
        title: 'Coconut Milk Rinse',
        ingredients: 'Coconut milk',
        method:
        'Massage on face for 10 mins; it heals sunburn and deeply hydrates.',
      ),
      Remedy(
        title: 'Multani Mitti & Lemon Pack',
        ingredients: 'Fuller’s earth, lemon juice',
        method:
        'Apply as cooling pack to draw out heat and brighten skin.',
      ),
    ],

    // ⚪ OPEN PORES
    'Open Pores': [
      Remedy(
        title: 'Ice Cube Rub',
        ingredients: 'Ice cubes wrapped in cloth',
        method:
        'Rub for 1–2 mins daily to tighten pores and refresh skin instantly.',
      ),
      Remedy(
        title: 'Apple Cider Vinegar Toner',
        ingredients: 'ACV diluted with water (1:3)',
        method:
        'Use after cleansing to shrink pores and restore pH balance.',
      ),
      Remedy(
        title: 'Egg White Mask',
        ingredients: '1 egg white, few drops of lemon juice',
        method:
        'Apply, let it dry, rinse with cool water to tighten skin and reduce pores.',
      ),
      Remedy(
        title: 'Tomato & Aloe Gel',
        ingredients: 'Tomato pulp, aloe vera gel',
        method:
        'Blend and apply 15 mins. Works great for oily and enlarged pores.',
      ),
      Remedy(
        title: 'Green Tea Ice Massage',
        ingredients: 'Frozen green tea cubes',
        method:
        'Massage daily to reduce oil and firm skin around the nose and cheeks.',
      ),
      Remedy(
        title: 'Cucumber Juice Toner',
        ingredients: 'Cucumber juice, cotton pad',
        method:
        'Apply daily for a cooling pore-tightening effect.',
      ),
      Remedy(
        title: 'Clay Mask Routine',
        ingredients: 'Multani mitti, rose water',
        method:
        'Apply once weekly to clean and minimize large pores naturally.',
      ),
      Remedy(
        title: 'Niacinamide Serum',
        ingredients: 'Niacinamide 5%',
        method:
        'Use daily to regulate oil and improve overall pore texture.',
      ),
    ],

    // 💧 OILY SKIN CONTROL
    'Oily Skin Control': [
      Remedy(
        title: 'Multani Mitti & Rose Water Mask',
        ingredients: 'Fuller’s earth, rose water',
        method:
        'Apply twice weekly to absorb excess oil and unclog pores.',
      ),
      Remedy(
        title: 'Aloe Vera Mattifying Gel',
        ingredients: 'Aloe vera gel, lemon juice',
        method:
        'Apply as oil-free moisturizer daily to balance sebum production.',
      ),
      Remedy(
        title: 'Green Tea Toner',
        ingredients: 'Brewed green tea, spray bottle',
        method:
        'Use twice daily to refresh and reduce oil buildup on skin.',
      ),
      Remedy(
        title: 'Apple Pulp Cleanser',
        ingredients: 'Mashed apple pulp',
        method:
        'Apply for 10 minutes; its acids gently reduce oil secretion.',
      ),
      Remedy(
        title: 'Clay & Tea Tree Pack',
        ingredients: 'Bentonite clay, tea tree oil drops',
        method:
        'Apply weekly to cleanse and control acne-causing bacteria.',
      ),
      Remedy(
        title: 'Cucumber & Lemon Toner',
        ingredients: 'Cucumber juice, lemon juice',
        method:
        'Wipe face with cotton pad daily for a matte, fresh look.',
      ),
      Remedy(
        title: 'Rice Water Splash',
        ingredients: 'Fermented rice water',
        method:
        'Use as natural toner to shrink pores and balance oily skin.',
      ),
      Remedy(
        title: 'Oil-Free Moisturizer Routine',
        ingredients: 'Niacinamide or gel-based moisturizer',
        method:
        'Apply twice daily to hydrate without clogging pores.',
      ),
      Remedy(
        title: 'Tomato Rub',
        ingredients: 'Half tomato slice',
        method:
        'Rub gently on face for 3 minutes daily to reduce oil and shine.',
      ),
    ],

    // 🌸 SENSITIVE SKIN
    'Sensitive Skin': [
      Remedy(
        title: 'Aloe Vera Soothing Gel',
        ingredients: 'Pure aloe vera gel',
        method:
        'Apply thin layer to calm redness and irritation instantly.',
      ),
      Remedy(
        title: 'Cucumber & Yogurt Mask',
        ingredients: 'Grated cucumber, yogurt',
        method:
        'Apply for 15 mins to soothe skin and reduce sensitivity.',
      ),
      Remedy(
        title: 'Oatmeal Paste',
        ingredients: 'Oatmeal, honey, milk',
        method:
        'Apply for 10 mins; acts as natural anti-inflammatory treatment.',
      ),
      Remedy(
        title: 'Rose Water Spray',
        ingredients: 'Pure rose water',
        method:
        'Use as face mist daily to hydrate and calm sensitive skin.',
      ),
      Remedy(
        title: 'Chamomile Compress',
        ingredients: 'Chamomile tea bag (cooled)',
        method:
        'Apply on skin to relieve irritation or burning sensation.',
      ),
      Remedy(
        title: 'Honey Barrier Mask',
        ingredients: 'Organic honey',
        method:
        'Apply thin layer for 10 mins to restore moisture and prevent rashes.',
      ),
      Remedy(
        title: 'Coconut Oil Massage',
        ingredients: 'Virgin coconut oil',
        method:
        'Massage gently before bed to repair skin barrier overnight.',
      ),
      Remedy(
        title: 'Avoid Harsh Cleansers',
        ingredients: 'Mild, fragrance-free cleanser',
        method:
        'Wash face with pH-balanced, sulfate-free cleanser twice daily.',
      ),
      Remedy(
        title: 'Sunscreen Shield',
        ingredients: 'Mineral-based sunscreen (zinc oxide)',
        method:
        'Always apply SPF 30+ before sun exposure to avoid redness and flare-ups.',
      ),
    ],

    // ✨ DULLNESS
    'Dullness': [
      Remedy(
        title: 'Lemon & Honey Glow Mask',
        ingredients: 'Lemon juice, honey',
        method:
        'Apply for 10 mins to restore radiance and fade dullness naturally.',
      ),
      Remedy(
        title: 'Papaya Brightening Pack',
        ingredients: 'Ripe papaya pulp',
        method:
        'Apply weekly for 15 mins to reveal glowing, renewed skin.',
      ),
      Remedy(
        title: 'Coffee Scrub',
        ingredients: 'Coffee grounds, coconut oil',
        method:
        'Massage gently to remove dead skin cells and boost circulation.',
      ),
      Remedy(
        title: 'Turmeric Milk Mask',
        ingredients: 'Turmeric, milk, honey',
        method:
        'Apply twice a week for brightening and anti-inflammatory effects.',
      ),
      Remedy(
        title: 'Orange Peel Pack',
        ingredients: 'Dried orange peel powder, yogurt',
        method:
        'Apply 20 mins weekly to lighten dull, tired skin tone.',
      ),
      Remedy(
        title: 'Aloe & Vitamin C Serum',
        ingredients: 'Aloe vera gel, Vitamin C drops',
        method:
        'Use daily morning routine to enhance glow and prevent pigmentation.',
      ),
      Remedy(
        title: 'Cucumber Splash',
        ingredients: 'Cucumber juice, rose water',
        method:
        'Wipe daily for an instant refreshing glow boost.',
      ),
      Remedy(
        title: 'Rice Water Toner',
        ingredients: 'Fermented rice water',
        method:
        'Use daily to smooth texture and add natural radiance.',
      ),
      Remedy(
        title: 'Green Tea & Honey Mask',
        ingredients: 'Used green tea leaves, honey',
        method:
        'Apply 15 mins weekly to detoxify and brighten skin naturally.',
      ),
    ],


  };


  @override
  Widget build(BuildContext context) {
    final filteredRemedies = allRemedies.entries
        .where((entry) =>
    (selectedProblem == 'All' || entry.key == selectedProblem))
        .expand((entry) => entry.value)
        .where(
            (r) => r.title.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌸 Skincare Remedies"),
        backgroundColor: Colors.teal.shade700,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: Colors.grey.shade100,
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 🔍 Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: "Search remedies...",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) => setState(() => searchQuery = value),
              ),
            ),
            const SizedBox(height: 10),

            // 🌿 Problem filter chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: skinProblems.map((problem) {
                  final selected = selectedProblem == problem;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(problem),
                      selected: selected,
                      selectedColor: Colors.teal.shade300,
                      onSelected: (_) =>
                          setState(() => selectedProblem = problem),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 10),

            // 🌸 Remedies List
            Expanded(
              child: ListView.builder(
                itemCount: filteredRemedies.length,
                itemBuilder: (context, index) {
                  final remedy = filteredRemedies[index];
                  return Card(
                    margin:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    child: ExpansionTile(
                      leading:
                      const Icon(Icons.spa, color: Colors.teal, size: 28),
                      title: Text(
                        remedy.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("🧴 Ingredients: ${remedy.ingredients}",
                                  style: const TextStyle(fontSize: 14)),
                              const SizedBox(height: 8),
                              Text("✨ Method: ${remedy.method}",
                                  style: const TextStyle(fontSize: 14)),
                            ],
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
      ),
    );
  }
}
