import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MeditationPage extends StatelessWidget {
  const MeditationPage({super.key});

  final List<Map<String, String>> meditations = const [
    {
      'type': 'Mindfulness Meditation',
      'duration': '10 min',
      'benefit': 'Reduces stress and anxiety',
      'url': 'https://youtu.be/6p_yaNFSYao?si=JOIx5MpslZvp-KqY',
    },
    {
      'type': 'Breathing Focus',
      'duration': '5 min',
      'benefit': 'Improves focus and calms the mind',
      'url': 'https://youtu.be/395ZloN4Rr8?si=JFLh_wrrocsvRXLT',
    },
    {
      'type': '5-Minute Guided Relaxation',
      'duration': '5 min',
      'benefit': 'Relaxes body and releases tension',
      'url': 'https://youtu.be/C5L8Z3qA1DA?si=xPqjpek0R8jcOFEX',
    },
    {
      'type': '4-7-8 Breathing Technique',
      'duration': '10 min',
      'benefit': 'Calms the nervous system naturally',
      'url': 'https://youtu.be/LiUnFJ8P4gM?si=1b-YhPRSQTH8q3Ia',
    },
    {
      'type': 'Belly Breathing Exercise',
      'duration': '8 min',
      'benefit': 'Deep breathing for relaxation',
      'url': 'https://youtu.be/9jpchJcKivk?si=mUZAah2VmFwunMMK',
    },
    {
      'type': 'Guided Mindfulness by Jon Kabat-Zinn',
      'duration': '5 min',
      'benefit': 'Centers your thoughts and emotions',
      'url': 'https://youtu.be/7WnZisfYMsE?si=Hi0knnbwMKrkXJo-',
    },
    {
      'type': 'Morning Gratitude Meditation',
      'duration': '10 min',
      'benefit': 'Boosts positivity and mindfulness for the day',
      'url': 'https://youtu.be/-9KLB2HI9BI?si=xJlk1J1As0om7zT8',
    },
    {
      'type': 'Body Scan Relaxation',
      'duration': '15 min',
      'benefit': 'Relaxes every muscle and relieves tension',
      'url': 'https://youtu.be/i7xGF8F28zo?si=2_FOZ-7aOMc6deTZ',
    },
    {
      'type': 'Visualization Meditation',
      'duration': '12 min',
      'benefit': 'Improves focus and mental clarity',
      'url': 'https://youtu.be/AEiC6Cnmi9I?si=Q2KXkWXJjhKmp184',
    },
    {
      'type': 'Deep Sleep Meditation',
      'duration': '20 min',
      'benefit': 'Promotes restful sleep and reduces overthinking',
      'url': 'https://youtu.be/lu_cLaBTXio?si=Xujm9JNWQReg34sM',
    },
    {
      'type': 'Loving Kindness Meditation',
      'duration': '10 min',
      'benefit': 'Enhances empathy and emotional balance',
      'url': 'https://youtu.be/sDi40FQcaIU?si=eMaIK7pGaUNxE7FJ',
    },
    {
      'type': 'Walking Meditation',
      'duration': '8 min',
      'benefit': 'Brings awareness to movement and breathing',
      'url': 'https://youtu.be/0nwqqOCtGEU?si=bCDba7byVGJ4rVzw',
    },
    {
      'type': 'Mantra Meditation',
      'duration': '15 min',
      'benefit': 'Calms the mind using repeated sacred words',
      'url': 'https://youtu.be/vH11undyI2o?si=hvTU5rzKmPBqOvpU',
    },
    {
      'type': 'Sound Bath Meditation',
      'duration': '20 min',
      'benefit': 'Uses soothing frequencies to reduce stress',
      'url': 'https://youtu.be/QxD6A3Zw_iU?si=odq_khG76nYZYVSz',
    },
    {
      'type': 'Chakra Balancing Meditation',
      'duration': '18 min',
      'benefit': 'Aligns energy centers and restores inner peace',
      'url': 'https://youtu.be/I6jP5oLdKpY?si=Qvd23XkCBrP6YGq9',
    },
    {
      'type': 'Anxiety Relief Meditation',
      'duration': '12 min',
      'benefit': 'Reduces worry and promotes calm thoughts',
      'url': 'https://youtu.be/YzRUEmqDJd8?si=a6WSCB9q3KQggNZh',
    },
    {
      'type': 'Mindful Eating Practice',
      'duration': '7 min',
      'benefit': 'Enhances awareness during meals and digestion',
      'url': 'https://youtu.be/rdb_pC3w-wc?si=wVNTXlDfSVObe9ED',
    },
    {
      'type': 'Evening Calm Meditation',
      'duration': '10 min',
      'benefit': 'Helps you unwind and reflect peacefully',
      'url': 'https://youtu.be/YlQLs17NfJE?si=lHw4XCxiZ3L6CdDN',
    },
    {
      'type': 'Focus & Productivity Meditation',
      'duration': '8 min',
      'benefit': 'Sharpens concentration and boosts motivation',
      'url': 'https://youtu.be/ausxoXBrmWs?si=QOtmQSljGiGZa9ya',
    },
    {
      'type': 'Alternate Nostril Breathing (Nadi Shodhana)',
      'duration': '6 min',
      'benefit': 'Balances energy and improves mental clarity',
      'url': 'https://youtu.be/l11qFpRqhIQ?si=ibZMLooZtilN33UE',
    },
    {
      'type': 'Box Breathing Exercise',
      'duration': '5 min',
      'benefit': 'Instantly reduces anxiety and improves control',
      'url': 'https://youtu.be/tEmt1Znux58?si=sgyZbINDb_yJ7K0d',
    },
    {
      'type': 'Progressive Muscle Relaxation',
      'duration': '10 min',
      'benefit': 'Releases body tension and improves sleep',
      'url': 'https://youtu.be/86HUcX8ZtAk?si=6t2V-877VwkDnla_',
    },
    {
      'type': 'Morning Energy Breathing',
      'duration': '5 min',
      'benefit': 'Increases oxygen and boosts alertness',
      'url': 'https://youtu.be/esr7Wug7-88?si=4bR_HXZkErpqqMcg',
    },
    {
      'type': 'Mindful Self-Compassion',
      'duration': '10 min',
      'benefit': 'Develops self-love and emotional healing',
      'url': 'https://youtu.be/T_80y_CT32c?si=rcr360mhr8gi4zSF',
    },
    {
      'type': 'Zen Garden Meditation',
      'duration': '15 min',
      'benefit': 'Improves inner peace and patience',
      'url': 'https://youtu.be/l_YSyUpf8Ec?si=tsQc3xPb-io0nWpO',
    },
    {
      'type': 'Guided Ocean Visualization',
      'duration': '10 min',
      'benefit': 'Brings calm using the sound of ocean waves',
      'url': 'https://youtu.be/_ZeEPo8w-n8?si=Xxw1vAqOWMxRr1Lk',
    },
  ];


  Future<void> _launchURL(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);

      // Check if app can open the link
      if (!await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      )) {
        throw 'Could not launch $url';
      }
    } catch (e) {
      // Show a snackbar if launch fails
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠️ Unable to open link. Try again later.'),
          backgroundColor: Colors.red.shade400,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFD7F8D2),
              Color(0xFFA5D6A7),
              Color(0xFF81C784),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 🌿 Custom AppBar Section
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Meditation & Mindfulness',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  '🧘‍♀️ Take a few moments to relax your body, calm your mind, and restore balance.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 🌸 Meditation Cards
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: meditations.length,
                  itemBuilder: (context, index) {
                    final m = meditations[index];
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                        leading: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.green.shade100,
                          child: Icon(
                            Icons.self_improvement_rounded,
                            size: 30,
                            color: Colors.green.shade800,
                          ),
                        ),
                        title: Text(
                          m['type']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Duration: ${m['duration']}',
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                'Benefit: ${m['benefit']}',
                                style: const TextStyle(
                                    color: Colors.black54, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.play_circle_fill_rounded,
                              color: Colors.green.shade700, size: 36),
                          onPressed: () => _launchURL(context, m['url']!),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
