import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';

class NoticesPage extends StatelessWidget {
  const NoticesPage({super.key});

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
            
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: const BoxDecoration(
                color: Color(0xFFf8fafc),
                border: Border(bottom: BorderSide(color: Color(0xFFe2e8f0))),
              ),
              child: Column(
                children: [
                  const Text(
                    'निवडणूक व सूचना',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'गावातील महत्वाच्या घडामोडी आणि अधिकृत सूचना.',
                    style: TextStyle(fontSize: 18, color: const Color(0xFF64748b)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Main Content
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 60,
                horizontal: isMobile ? 20 : (width - 1100) / 2 > 0 ? (width - 1100) / 2 : 40,
              ),
              child: Column(
                children: [
                  _noticeCard('०१ जाने २०२६', 'गावासभेचे आयोजन - २६ जानेवारी रोजी', 'भारतीय प्रजासत्ताक दिनानिमित्त कुची ग्रामपंचायतीची विशेष ग्रामसभा सकाळी ९ वाजता आयोजित केली आहे. तरी सर्व ग्रामस्थांनी या सभेला उपस्थित राहून गावाच्या विकास कामांवर चर्चा करावी.', true),
                  _noticeCard('२८ डिसें २०२५', 'पाणीपट्टी भरणा करण्याबाबत आवाहन', 'गावातील पाणीपुरवठा सुरळीत राहण्यासाठी सर्व नागरिकांनी आपली थकबाकी असलेली पाणीपट्टी ३१ जानेवारी २०२६ पर्यंत जमा करावी, अन्यथा नळ कनेक्शन तोडले जाईल.', false),
                  _noticeCard('१५ डिसें २०२५', 'स्वच्छता मोहीम - रविवार विशेष', 'येत्या रविवारी गावातील सार्वजनिक ठिकाणांच्या स्वच्छतेसाठी विशेष मोहिमेचे आयोजन केले आहे. तरुणांनी आणि स्वयंसेवकांनी जास्तीत जास्त सहभाग नोंदवावा.', false),
                  _noticeCard('०५ डिसें २०२५', 'रेशन कार्डांचे नूतनीकरण', 'ज्या ग्रामस्थांचे रेशन कार्ड जुने झाले आहे किंवा खराब झाले आहे, त्यांनी नूतनीकरणासाठी ग्रामपंचायत कार्यालयात संपर्क साधावा.', false),
                ],
              ),
            ),
            
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  Widget _noticeCard(String date, String title, String desc, bool isNew) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isNew ? const Color(0xFFbfdbfe) : const Color(0xFFf1f5f9), width: isNew ? 2 : 1),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFea580c).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                  child: Text(date, style: const TextStyle(color: Color(0xFFea580c), fontWeight: FontWeight.bold, fontSize: 13)),
                ),
                if (isNew) ...[
                  const SizedBox(width: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFF1d4ed8), borderRadius: BorderRadius.circular(4)),
                    child: const Text('नवीन', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 20),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a))),
            const SizedBox(height: 15),
            Text(desc, style: const TextStyle(fontSize: 16, color: Color(0xFF475569), height: 1.6)),
            const SizedBox(height: 25),
            TextButton(onPressed: () {}, child: const Text('डाउनलोड करा (PDF) →', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
}
