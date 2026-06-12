import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticlesPage extends StatelessWidget {
  const ArticlesPage({super.key});

  final List<Map<String, String>> articles = const [
    {
      'title': 'Benefits of Tulsi',
      'snippet': 'Tulsi boosts immunity and reduces stress...',
      'url': 'https://timesofindia.indiatimes.com/life-style/home-garden/why-every-home-needs-a-tulsi-plant-9-powerful-health-and-spiritual-benefits/articleshow/123090482.cms'
    },
    {
      'title': 'Ayurvedic Detox',
      'snippet': 'Daily detox drinks to cleanse your system...',
      'url': 'https://www.arhantayoga.org/blog/the-ayurvedic-detox-guide/'
    },
    {
      'title': 'Health Benefits of Ginger',
      'snippet': 'Ginger aids digestion, reduces nausea, and boosts immunity...',
      'url': 'https://www.healthline.com/nutrition/11-proven-benefits-of-ginger'
    },
    {
      'title': 'The Power of Ashwagandha',
      'snippet': 'Ashwagandha helps reduce stress, improve stamina, and enhance brain function...',
      'url': 'https://www.medicalnewstoday.com/articles/324769'
    },
    {
      'title': 'Ayurvedic Herbs for Immunity',
      'snippet': 'Tulsi, turmeric, and amla are top herbs to strengthen your immune system...',
      'url': 'https://www.ayurtimes.com/ayurvedic-herbs-to-boost-immunity/'
    },
    {
      'title': 'Turmeric: Golden Spice of Life',
      'snippet': 'Turmeric contains curcumin, which reduces inflammation and supports overall health...',
      'url': 'https://www.webmd.com/diet/health-benefits-turmeric'
    },
    {
      'title': 'Benefits of Amla (Indian Gooseberry)',
      'snippet': 'Amla is rich in vitamin C and antioxidants, supporting immunity and digestion...',
      'url': 'https://www.benefits-of-amla.com/'
    },
    {
      'title': 'Ayurvedic Daily Routine',
      'snippet': 'Learn how to align your daily habits with Ayurvedic principles for better health...',
      'url': 'https://www.ayurveda.com/resources/ayurvedic-daily-routine/'
    },
    {
      'title': 'Meditation for Stress Relief',
      'snippet': 'Ayurveda recommends meditation to calm the mind and reduce stress...',
      'url': 'https://www.mindful.org/meditation-for-stress/'
    },
    {
      'title': 'Herbal Teas for Wellness',
      'snippet': 'Tulsi, ginger, and chamomile teas help detoxify and improve digestion...',
      'url': 'https://www.medicalnewstoday.com/articles/best-herbal-teas'
    },
    {
      'title': 'Ayurvedic Detox Diet',
      'snippet': 'A simple diet plan to cleanse your system according to Ayurveda...',
      'url': 'https://www.ayurvedacollege.com/articles/ayurvedic-detox-diet/'
    },
    {
      'title': 'Benefits of Triphala',
      'snippet': 'Triphala is an Ayurvedic herb blend that supports digestion, detoxification, and eye health...',
      'url': 'https://www.ayurvedicherbs.co.uk/triphala-benefits/'
    },
    {
      'title': 'Ashwagandha: Health Benefits & Uses',
      'snippet': 'Learn how Ashwagandha reduces stress, boosts energy, and supports brain health...',
      'url': 'https://www.medicalnewstoday.com/articles/318407'
    },
    {
      'title': '10 Healthy Herbal Teas You Should Try',
      'snippet': 'Discover teas like chamomile, tulsi, and peppermint that promote relaxation and detox...',
      'url': 'https://www.healthline.com/nutrition/10-herbal-teas'
    },
    {
      'title': '12 Proven Benefits of Peppermint Tea',
      'snippet': 'Peppermint tea helps digestion, relieves tension, and boosts energy naturally...',
      'url': 'https://www.healthline.com/nutrition/12-proven-health-benefits-of-peppermint-tea'
    },
    {
      'title': '11 Proven Health Benefits of Ginger',
      'snippet': 'Ginger reduces inflammation, aids nausea, and strengthens immunity...',
      'url': 'https://www.healthline.com/nutrition/11-proven-health-benefits-of-ginger'
    },
    {
      'title': 'Turmeric: Golden Spice of Life',
      'snippet': 'Turmeric with curcumin fights inflammation and supports overall well-being...',
      'url': 'https://www.webmd.com/diet/health-benefits-turmeric'
    },
    {
      'title': '10 Evidence-Based Benefits of Green Tea',
      'snippet': 'Green tea boosts brain function, fat loss, and protects against cancer...',
      'url': 'https://www.healthline.com/nutrition/top-10-evidence-based-health-benefits-of-green-tea'
    },
    {
      'title': 'Green Tea: Health Benefits and Research',
      'snippet': 'Learn about antioxidants, metabolism support, and heart benefits of green tea...',
      'url': 'https://www.medicalnewstoday.com/articles/269538'
    },
    {
      'title': 'Ashwagandha and Stress Relief',
      'snippet': 'Research shows Ashwagandha reduces cortisol and improves sleep quality...',
      'url': 'https://ods.od.nih.gov/factsheets/Ashwagandha-HealthProfessional/'
    },
    {
      'title': 'Herbal Teas for Cholesterol Management',
      'snippet': 'Certain herbal teas like hibiscus and green tea help balance cholesterol levels...',
      'url': 'https://www.healthline.com/health/high-cholesterol/herbal-tea'
    },
    {
      'title': 'Triphala: The Ancient Ayurvedic Cleanser',
      'snippet': 'Triphala supports digestion, detoxification, and longevity in Ayurveda...',
      'url': 'https://www.ayurvedicherbs.co.uk/triphala-benefits/'
    },
    {
      'title': 'The Ayurvedic Daily Routine (Dinacharya)',
      'snippet': 'A structured daily regimen according to Ayurveda to cleanse body & mind, regulate digestion and promote longevity...',
      'url': 'https://www.ayurveda.com/the-daily-routine/'  // source: Ayurveda article :contentReference[oaicite:0]{index=0}
    },
    {
      'title': 'Ayurvedic Introduction to Daily Routine',
      'snippet': 'An introduction to Dinacharya — the foundational daily practices in Ayurveda for vibrant health...',
      'url': 'https://www.banyanbotanicals.com/pages/ayurvedic-introduction-to-daily-routine'  // source: Banyan Botanicals article :contentReference[oaicite:1]{index=1}
    },
    {
      'title': 'How to Build an Ayurvedic Morning Routine',
      'snippet': 'Six simple rituals to align with dosha energies and start your day with clarity and balance...',
      'url': 'https://www.saumya-ayurveda.com/post/ayurvedic-morning-routine-6-rituals-for-a-calm-and-centered-day'  // source: Saumya Ayurveda article :contentReference[oaicite:2]{index=2}
    },
    {
      'title': 'Ayurvedic Daily Practices to Transform Your Health',
      'snippet': 'Everyday habits recommended in Ayurveda like waking early, cleansing, mindful eating and movement for better wellbeing...',
      'url': 'https://www.ayurveda.com/ayurvedic-daily-practices-to-transform-your-health/'  // source: Ayurveda article :contentReference[oaicite:3]{index=3}
    },
    {
      'title': 'Ayurvedic Tips for Self-Care and Self-Healing',
      'snippet': 'Incorporates self-massage, conscious eating, fixed meal times, yoga and digestion support — simple everyday wisdom...',
      'url': 'https://www.ayurooms.com/ayurveda-tips.html'  // source: Ayurooms article :contentReference[oaicite:4]{index=4}
    },
    {
      'title': 'The Benefits of Holy Basil (Tulsi)',
      'snippet': 'Research shows holy basil can lower blood sugar, reduce LDL cholesterol and relieve inflammation and stress…',
      'url': 'https://health.clevelandclinic.org/benefits-of-holy-basil'  // source: Cleveland Clinic article :contentReference[oaicite:5]{index=5}
    },
    {
      'title': '5 Surprising Health Benefits of Coriander (Dhaniya)',
      'snippet': 'Coriander helps lower blood sugar, fight infections, and supports heart, brain and digestive health…',
      'url': 'https://www.healthline.com/nutrition/coriander-benefits'
    },
    {
      'title': 'Are There Health Benefits to Drinking Fennel Tea?',
      'snippet': 'Fennel tea may relieve period pain, regulate blood sugar, support digestion, and detox…',
      'url': 'https://www.medicalnewstoday.com/articles/319651'
    },
    {
      'title': 'Coriander (Coriandrum sativum): Overview of Potential Health Benefits',
      'snippet': 'Research shows coriander polyphenols may help with obesity, metabolic syndrome, inflammation…',
      'url': 'https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10220854/'
    },
    {
      'title': 'Fennel Tea: What Is It & Health Benefits',
      'snippet': 'Fennel has antibacterial, antioxidant properties and supports digestion and detox…',
      'url': 'https://www.healthline.com/health/fennel-tea'
    },
    {
      'title': 'The Health Benefits of Cilantro (Coriander)',
      'snippet': 'Cilantro may reduce risk of heart disease, diabetes, obesity and oxidative stress…',
      'url': 'https://www.news-medical.net/health/The-Health-Benefits-of-Cilantro-(Coriander).aspx'
    },
    {
      'title': 'Benefits of Drinking Fennel Tea',
      'snippet': 'Fennel tea may improve bowel function, reduce bloating and support liver/kidney health…',
      'url': 'https://www.yorktest.com/blog/benefits-of-drinking-fennel-tea/'
    },
    {
      'title': 'Coriander Benefits, Nutrition and Uses',
      'snippet': 'Coriander seeds help improve cholesterol, support thyroid health, and provide antioxidants…',
      'url': 'https://draxe.com/nutrition/coriander/'
    },
    {
      'title': '10 Delicious Herbs & Spices with Science-Backed Health Benefits',
      'snippet': 'Reviews 10 herbs & spices worldwide with research-supported health benefits…',
      'url': 'https://www.healthline.com/nutrition/10-healthy-herbs-and-spices'
    },
    {
      'title': 'Health Benefits of Culinary Herbs & Spices',
      'snippet': 'Spices and herbs possess antioxidant, anti-inflammatory, and cholesterol-lowering activities…',
      'url': 'https://pubmed.ncbi.nlm.nih.gov/30651162/'
    },
    {
      'title': 'Historical Review of Medicinal Plants’ Usage',
      'snippet': 'Oldest written evidence of medicinal-plant use dating back 5,000 years…',
      'url': 'https://pmc.ncbi.nlm.nih.gov/articles/PMC3358962/'
    },
    {
      'title': 'Current State of Research on Clinical Benefits of Herbal Medicines',
      'snippet': 'Reviews clinical evidence of herbal medicines for psychosomatic, gastro, UTI, URTI conditions…',
      'url': 'https://www.frontiersin.org/journals/pharmacology/articles/10.3389/fphar.2023.1234701/full'
    },
    {
      'title': 'Health-Promoting Properties of Common Herbs',
      'snippet': 'Research interest on herbs with hypolipidemic, antiplatelet, antitumor, immune-stimulating properties…',
      'url': 'https://ajcn.nutrition.org/article/S0002-9165%2822%2904096-5/fulltext'
    },
    {
      'title': 'Increase Intake of Fresh Herbs for Everyday Health',
      'snippet': 'Fresh herbs contain large amounts of vitamins A, C, K and polyphenols that reduce chronic inflammation…',
      'url': 'https://www.canr.msu.edu/news/increase_intake_of_fresh_herbs_for_everyday-health'
    },
    {
      'title': 'Herbs | Better Health Channel – Overview',
      'snippet': 'Consuming herbs may help prevent/manage heart disease, cancer and diabetes. Research ongoing…',
      'url': 'https://www.betterhealth.vic.gov.au/health/healthyliving/herbs'
    },
    {
      'title': 'Why People Use Herbal Medicine: Insights from a Focus-Group Study',
      'snippet': 'Focus-group study: reasons for herbal medicine use include past good experience, tradition, preventing illness…',
      'url': 'https://pmc.ncbi.nlm.nih.gov/articles/PMC5855977/'
    },
    {
      'title': 'Spices & Herbs That Can Help You Stay Healthy',
      'snippet': 'Herbs & spices fight inflammation, reduce cell-damage; each rich in phytochemicals…',
      'url': 'https://www.webmd.com/healthy-aging/features/spices-and-herbs-health-benefits'
    },
    {
      'title': 'Do Herbs & Spices Have Health Benefits? – British Heart Foundation',
      'snippet': 'Some herbs/spices linked to heart & circulatory health; research promising but not definitive…',
      'url': 'https://www.bhf.org.uk/informationsupport/heart-matters-magazine/nutrition/do-herbs-and-spices-have-health-benefits'
    },

    {
      'title': 'Coriander Seed Tea: Benefits for Digestion & Detox',
      'snippet': 'Coriander seed tea helps flush urinary system, reduce fluid retention and cleanse body…',
      'url': 'https://www.menopausenaturalsolutions.com/blog/coriander'
    },
    {
      'title': 'Fennel and Fennel Seeds: Nutrition and Benefits',
      'snippet': 'Fennel seed extract shows hepatoprotective, antidiabetic and digestive-aid effects…',
      'url': 'https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4137549/'
    },
    {
      'title': 'Everything You Need to Know About Coriander',
      'snippet': 'Coriander contains powerful antioxidants, supports immune health and has neuroprotective effects…',
      'url': 'https://www.verywellhealth.com/coriander-7488672'
    },

    {
      'title': 'Health Benefits of Tulsi: Significance & Uses',
      'snippet': 'Tulsi supports immunity, contains antioxidants and is rich in phytochemicals that protect organs from stress and toxins…',
      'url': 'https://redcliffelabs.com/myhealth/health/health-benefits-of-tulsi-significance-nutritional-value-and-uses/'  // source: Redcliffe Labs article :contentReference[oaicite:6]{index=6}
    },
    {
      'title': 'Triphala: The Ancient Ayurvedic Cleanser',
      'snippet': 'Triphala supports digestion, detoxification, ocular health and is revered in Ayurveda as a holistic tonic…',
      'url': 'https://www.ayurvedicherbs.co.uk/triphala-benefits/'  // previous format; verifying as working link
    },
    {
      'title': 'Ayurvedic Self-Care: Daily Wellness Practices',
      'snippet': 'Daily self-care practices in Ayurveda such as oil massage (abhyanga), yoga, mindfulness, herbal support and more…',
      'url': 'https://www.deepammeditours.com/blog/ayurvedic-self-care-practices-for-daily-wellness/'  // source: Deepam MediTours article :contentReference[oaicite:7]{index=7}
    },
    {
      'title': 'Holy Basil: Benefits for Your Brain & Body',
      'snippet': 'Holy basil may reduce anxiety, protect the brain and body from oxidative stress and support healthy ageing…',
      'url': 'https://www.healthline.com/health/food-nutrition/basil-benefits'  // source: Healthline article :contentReference[oaicite:8]{index=8}
    },


  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Articles'),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Go back to previous screen
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              title: Text(
                article['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(article['snippet']!),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.link, color: Colors.green),
                onPressed: () async {
                  final url = Uri.parse(article['url']!);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
