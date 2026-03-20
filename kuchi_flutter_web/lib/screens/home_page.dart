import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';
import '../widgets/hero_section.dart';
import '../widgets/marquee_text.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
            const HeroSection(),
            const MarqueeText(
              text: 'सर्व ग्रामस्थांना सूचित करण्यात येते की २६ जानेवारी रोजी सकाळी ९ वाजता ग्रामसभा आयोजित केली आहे. तरी सर्वांनी उपस्थित राहावे. • नवीन घरपट्टी भरण्यासाठी ग्रामपंचायत कार्यालयाशी संपर्क साधावा.',
            ),
            
            // Stats Section (Colorful and Interactive)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 60),
              color: const Color(0xFF0f172a),
              child: Wrap(
                spacing: 40,
                runSpacing: 40,
                alignment: WrapAlignment.center,
                children: [
                  _statItem('१२,०००+', 'एकूण लोकसंख्या', Icons.people),
                  _statItem('२,५००+', 'एकूण कुटुंबे', Icons.family_restroom),
                  _statItem('४', 'शाळा व महाविद्यालये', Icons.school),
                  _statItem('२', 'आरोग्य केंद्रे', Icons.health_and_safety),
                ],
              ),
            ),

            // Main Content Area
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 80,
                horizontal: isMobile ? 20 : (width - 1200) / 2 > 0 ? (width - 1200) / 2 : 40,
              ),
              child: Column(
                children: [
                  if (!isMobile)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _leftContent(context)),
                        const SizedBox(width: 80),
                        Expanded(flex: 1, child: _rightSidebar(context)),
                      ],
                    )
                  else
                    Column(
                      children: [
                        _leftContent(context),
                        const SizedBox(height: 50),
                        _rightSidebar(context),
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

  Widget _statItem(String value, String label, IconData icon) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFf59e0b), size: 40),
          const SizedBox(height: 15),
          Text(
            value,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Color(0xFF94a3b8)),
          ),
        ],
      ),
    );
  }

  Widget _leftContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // About Section with Image
        Row(
          children: [
            Container(width: 4, height: 32, decoration: BoxDecoration(color: const Color(0xFF2563eb), borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 15),
            const Text(
              'आमच्या गावाबद्दल माहिती',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFF0f172a)),
            ),
          ],
        ),
        const SizedBox(height: 30),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=800&q=80',
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          'कुची हे सांगली जिल्ह्यातील वाळवा तालुक्यातील एक ऐतिहासिक आणि सांस्कृतिक वारसा लाभलेले गाव आहे. कृष्णा नदीच्या खोऱ्यात वसलेले हे गाव शेती आणि शिक्षणात अग्रेसर आहे. ग्रामपंचायतीच्या माध्यमातून गावात विविध विकास कामे अविरत सुरू आहेत.',
          style: TextStyle(fontSize: 18, color: Color(0xFF475569), height: 1.8),
        ),
        const SizedBox(height: 20),
        const Text(
          'गावातील स्वच्छता, आरोग्य, शिक्षण आणि पायाभूत सुविधांचा विकास करणे हे आमचे मुख्य ध्येय आहे. पारदर्शक कारभार आणि लोकांचा सहभाग यामुळे कुची गावाने विकासाचे अनेक टप्पे पार केले आहेत.',
          style: TextStyle(fontSize: 18, color: Color(0xFF475569), height: 1.8),
        ),
        
        const SizedBox(height: 80),

        // Quick Services
        const Text(
          'त्वरित सेवा व अर्ज',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF0f172a)),
        ),
        const SizedBox(height: 10),
        Container(width: 60, height: 4, decoration: BoxDecoration(color: const Color(0xFFf59e0b), borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 40),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1 : 3,
          crossAxisSpacing: 30,
          mainAxisSpacing: 30,
          childAspectRatio: MediaQuery.of(context).size.width < 1200 ? 0.5 : 0.7,
          children: [
            _serviceCard(context, Icons.note_add, 'जन्म दाखला', 'जन्म नोंदणी व अधिकृत दाखला मिळवण्यासाठी ऑनलाईन अर्ज करा.', '/form/birth'),
            _serviceCard(context, Icons.description, 'मृत्यु दाखला', 'मृत्यु नोंदणी व दाखला मिळवण्यासाठी आवश्यक माहिती व अर्ज.', '/form/death'),
            _serviceCard(context, Icons.favorite, 'विवाह नोंदणी', 'विवाह नोंदणी प्रमाणपत्र मिळवण्यासाठीची प्रक्रिया व फॉर्म.', '/form/marriage'),
          ],
        ),

        const SizedBox(height: 60),

        // Digital Vision Section
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: const Color(0xFFf8fafc),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFe2e8f0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Color(0xFFeab308)),
                  SizedBox(width: 10),
                  Text(
                    'डिजिटल ग्रामपंचायत संकल्पना',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'भारत सरकारच्या Digital India आणि e-Governance उपक्रमांशी सुसंगत राहून आम्ही आपल्या गावाला डिजिटल करण्यासाठी कटिबद्ध आहोत.',
                style: TextStyle(fontSize: 16, color: Color(0xFF475569), height: 1.5),
              ),
              const SizedBox(height: 25),
              _visionItem(Icons.check_circle_outline, 'पारदर्शक कारभार आणि विकास कामांची ऑनलाईन माहिती.'),
              _visionItem(Icons.check_circle_outline, 'तक्रार निवारण आणि ट्रॅकिंग सुविधा.'),
              _visionItem(Icons.check_circle_outline, 'व्हॉट्सॲप आणि एसएमएसद्वारे महत्वपूर्ण सूचना.'),
              _visionItem(Icons.check_circle_outline, 'मोबाईल-फ्रेंडली आणि मराठी भाषेतील सुलभ सेवा.'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _visionItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF1d4ed8)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15, color: Color(0xFF334155)))),
        ],
      ),
    );
  }

  Widget _rightSidebar(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Notices Card
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFe2e8f0)),
            boxShadow: [BoxShadow(color: const Color(0xFF0f172a).withOpacity(0.04), blurRadius: 20)],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  color: Color(0xFF2563eb),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.notifications_active, color: Colors.white),
                    SizedBox(width: 15),
                    Text('ताज्या सूचना', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Colors.white)),
                  ],
                ),
              ),
              _noticeItem('०१ जाने २०२६', 'गावासभेचे आयोजन - २६ जानेवारी रोजी सकाळी ९ वाजता.'),
              const Divider(height: 1, color: Color(0xFFf1f5f9)),
              _noticeItem('२८ डिसें २०२५', '२०२५-२६ या वर्षातील घरपट्टी व पाणीपट्टी भरणा करण्याबाबत आवाहन.'),
              Padding(
                padding: const EdgeInsets.all(25),
                child: ElevatedButton(
                  onPressed: () => context.go('/notices'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    backgroundColor: const Color(0xFF2563eb).withOpacity(0.1),
                    foregroundColor: const Color(0xFF2563eb),
                  ),
                  child: const Text('सर्व सूचना पहा', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 40),

        // Sarpanch Message Card
        Container(
          padding: const EdgeInsets.all(35),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1e3a8a), Color(0xFF2563eb)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: const Color(0xFF2563eb).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                   CircleAvatar(
                     radius: 25,
                     backgroundColor: Colors.white24,
                     child: Icon(Icons.person, color: Colors.white),
                   ),
                   SizedBox(width: 15),
                   Text('सरपंच संदेश', style: TextStyle(color: Color(0xFFfacc15), fontSize: 22, fontWeight: FontWeight.w900)),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                '"गावाचा सर्वांगीण विकास हेच आमचे ध्येय आहे. आधुनिक आणि डिजिटल कुची ग्रामपंचायतीच्या माध्यमातून आम्ही ग्रामस्थांना तत्पर आणि पारदर्शक सेवा देण्यास प्रयत्नशील आहोत."',
                style: TextStyle(color: Colors.white, fontStyle: FontStyle.italic, height: 1.8, fontSize: 16),
              ),
              const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('श्री. रणजित पाटील', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                    Text('सरपंच, कुची ग्रामपंचायत', style: TextStyle(color: Color(0xFFbfdbfe), fontSize: 14)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _serviceCard(BuildContext context, IconData icon, String title, String desc, String path) {
    return InkWell(
      onTap: () => context.go(path),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFf1f5f9)),
          boxShadow: [
            BoxShadow(color: const Color(0xFF0f172a).withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2563eb).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF2563eb), size: 32),
            ),
            const SizedBox(height: 25),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 22, color: Color(0xFF0f172a)),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Text(
              desc,
              style: const TextStyle(fontSize: 15, color: Color(0xFF64748b), height: 1.6),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Row(
              children: [
                Text('अर्ज सुरु करा', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                const SizedBox(width: 8),
                Icon(Icons.arrow_forward_ios, size: 14, color: Theme.of(context).primaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _noticeItem(String date, String title) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(date, style: const TextStyle(color: Color(0xFFea580c), fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF1e293b))),
        ],
      ),
    );
  }
}
