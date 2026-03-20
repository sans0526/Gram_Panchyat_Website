import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isMobile = width < 900;

    return Scaffold(
      endDrawer: isMobile ? const MobileDrawer() : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CustomHeader(),
            
            // Breadcrumbs / Page Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: const BoxDecoration(
                color: Color(0xFFeff6ff),
                border: Border(bottom: BorderSide(color: Color(0xFFdbeafe))),
              ),
              child: Column(
                children: [
                  const Text(
                    'आमच्याविषयी',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'कुची ग्रामपंचायत - पारदर्शकता, विकास आणि लोकसहभागाचे प्रतीक.',
                    style: TextStyle(fontSize: 18, color: const Color(0xFF64748b)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Main Content Area
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 60,
                horizontal: isMobile ? 20 : (width - 1100) / 2 > 0 ? (width - 1100) / 2 : 40,
              ),
              child: Column(
                children: [
                  if (!isMobile)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _villageInfo()),
                        const SizedBox(width: 50),
                        Expanded(flex: 1, child: _statsTable()),
                      ],
                    )
                  else
                    Column(
                      children: [
                        _villageInfo(),
                        const SizedBox(height: 50),
                        _statsTable(),
                      ],
                    ),
                  
                  const SizedBox(height: 60),
                  
                  // Vision and Mission
                  Wrap(
                    spacing: 30,
                    runSpacing: 30,
                    children: [
                      _visionMissionCard(
                        'आमची दृष्टी (Vision)',
                        '"कुची गावाला एक आदर्श, स्वच्छ, सुंदर आणि स्वयंपूर्ण गाव बनवणे. जिथे प्रत्येक नागरिकाला मूलभूत सुविधा मिळतील आणि विकासाची समान संधी उपलब्ध होईल."',
                        const Color(0xFFeff6ff),
                        const Color(0xFF1e3a8a),
                        Icons.visibility,
                        isMobile,
                      ),
                      _visionMissionCard(
                        'आमचे ध्येय (Mission)',
                        '• १००% साक्षरता आणि डिजिटल साक्षरता\n• कचरामुक्त आणि प्लास्टिकमुक्त गाव\n• शुद्ध आणि मुबलक पाणीपुरवठा\n• महिला सक्षमीकरण आणि बचत गटांना प्रोत्साहन\n• पर्यावरण संवर्धन आणि वृक्षारोपण',
                        const Color(0xFFfffbeb),
                        const Color(0xFF854d0e),
                        Icons.flag,
                        isMobile,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  Widget _villageInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 10, height: 40, decoration: BoxDecoration(color: const Color(0xFFeab308), borderRadius: BorderRadius.circular(5))),
            const SizedBox(width: 15),
            const Text(
              'ग्रामपंचायत माहिती',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1e293b)),
            ),
          ],
        ),
        const SizedBox(height: 25),
        const Text(
          'कुची हे गाव सांगली जिल्ह्यातील वाळवा तालुक्यात वसलेले आहे. गावाला मोठी ऐतिहासिक आणि सामाजिक पार्श्वभूमी लाभली आहे. गावाची ग्रामपंचायत १९५६ साली स्थापन झाली असून, तेव्हापासून आजपर्यंत गावाने विकासाचे अनेक टप्पे पार केले आहेत.',
          style: TextStyle(fontSize: 18, color: Color(0xFF475569), height: 1.6),
        ),
        const SizedBox(height: 15),
        const Text(
          'कृष्णा नदीच्या सुपीक पट्ट्यात असल्याने येथे शेती हा मुख्य व्यवसाय आहे. ऊस, सोयाबीन आणि हळद ही येथील प्रमुख पिके आहेत. गावात सहकार क्षेत्रामुळे मोठी आर्थिक उलाढाल होते.',
          style: TextStyle(fontSize: 18, color: Color(0xFF475569), height: 1.6),
        ),
        const SizedBox(height: 15),
        const Text(
          'शिक्षण, आरोग्य and पायाभूत सुविधांमध्ये कुची गाव नेहमीच अग्रेसर राहिले आहे. संत गाडगेबाबा ग्रामस्वच्छता अभियानात गावाने विशेष नैपुण्य मिळवले आहे.',
          style: TextStyle(fontSize: 18, color: Color(0xFF475569), height: 1.6),
        ),
      ],
    );
  }

  Widget _statsTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFe2e8f0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: Color(0xFFf8fafc),
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: const Center(
              child: Text(
                'गावाची सांख्यिकी माहिती',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
              ),
            ),
          ),
          _statRow(Icons.location_city, 'जिल्हा', 'सांगली'),
          _statRow(Icons.map, 'तालुका', 'वाळवा'),
          _statRow(Icons.event, 'स्थापना वर्ष', '१९५६'),
          _statRow(Icons.people, 'एकूण लोकसंख्या', '१५,०००+ (अंदाजे)'),
          _statRow(Icons.check_circle, 'साक्षरता दर', '८८%'),
          _statRow(Icons.dashboard, 'एकूण वॉर्ड', '६', last: true),
        ],
      ),
    );
  }

  Widget _statRow(IconData icon, String label, String value, {bool last = false}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: last ? null : const Border(bottom: BorderSide(color: Color(0xFFf1f5f9))),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1d4ed8), size: 18),
          const SizedBox(width: 15),
          Text(label, style: const TextStyle(color: Color(0xFF64748b), fontSize: 16)),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1e293b))),
        ],
      ),
    );
  }

  Widget _visionMissionCard(String title, String desc, Color bgColor, Color titleColor, IconData icon, bool isMobile) {
    return Container(
      width: isMobile ? double.infinity : 500,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: titleColor.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: titleColor, size: 32),
              const SizedBox(width: 15),
              Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: titleColor)),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            desc,
            style: TextStyle(fontSize: 16, color: titleColor.withOpacity(0.8), height: 1.6, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}
