import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';
import 'package:go_router/go_router.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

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
            
            // Page Header with Gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 80),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0f172a), Color(0xFF1e40af)],
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'योजना व सेवा',
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1.5),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'ग्रामपंचायतीतर्फे ग्रामस्थांसाठी उपलब्ध असलेल्या आधुनिक डिजिटल सेवा आणि शासकीय योजना.',
                      style: TextStyle(fontSize: 20, color: Colors.white.withOpacity(0.8)),
                      textAlign: TextAlign.center,
                    ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'प्रशासकीय सेवा',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1e293b)),
                  ),
                  const SizedBox(height: 10),
                  Container(width: 80, height: 4, color: const Color(0xFFeab308)),
                  const SizedBox(height: 40),
                  
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: isMobile ? (width < 600 ? 1 : 2) : 3,
                    crossAxisSpacing: 30,
                    mainAxisSpacing: 30,
                    childAspectRatio: 0.6,
                    children: [
                      _serviceDetailCard(context, Icons.badge, 'जन्म दाखला', 'कुटुंबातील नवीन बालकाच्या जन्माचा दाखला मिळवण्यासाठी अर्ज करा. आवश्यक कागदपत्रे: रुग्णालयाचा दाखला, आई-वडिलांचे आधार कार्ड.', '/form/birth'),
                      _serviceDetailCard(context, Icons.priority_high, 'मृत्यु दाखला', 'मृत्यु नोंदणी व दाखला मिळवण्यासाठी माहिती व अर्ज. आवश्यक कागदपत्रे: रुग्णालयाचा दाखला किंवा स्मशानभूमी पावती.', '/form/death'),
                      _serviceDetailCard(context, Icons.favorite, 'विवाह नोंदणी', 'विवाह नोंदणी प्रमाणपत्र मिळवण्यासाठी माहिती. आवश्यक कागदपत्रे: लग्नाची पत्रिका, वधू-वरांचे पुरावे, साक्षीदार.', '/form/marriage'),
                      _serviceDetailCard(context, Icons.home, 'मालमत्ता पत्र (8A)', 'घरपट्टी आणि मालमत्तेची नोंद सुधारण्यासाठी अर्ज.', '/contact'),
                      _serviceDetailCard(context, Icons.article, 'उत्पन्नाचा दाखला', 'सरकारी योजनांसाठी लागणारा उत्पन्नाचा दाखला.', '/contact'),
                      _serviceDetailCard(context, Icons.waves, 'नळ जोडणी', 'नवीन नळ जोडणी घेण्यासाठी अर्ज आणि माहिती.', '/contact'),
                    ],
                  ),

                  const SizedBox(height: 80),

                  const Text(
                    'डिजिटल ग्रामपंचायत उपक्रम',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1e293b)),
                  ),
                  const SizedBox(height: 10),
                  Container(width: 80, height: 4, color: const Color(0xFFeab308)),
                  const SizedBox(height: 40),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: isMobile ? (width < 600 ? 1 : 2) : 3,
                    crossAxisSpacing: 30,
                    mainAxisSpacing: 30,
                    childAspectRatio: 0.6,
                    children: [
                      _serviceDetailCard(context, Icons.phonelink, 'डिजिटल मार्गदर्शन', 'जन्म-मृत्यू नोंद, रहिवासी दाखला आणि कुटुंब नोंद यांसारख्या सेवांचे डिजिटल मार्गदर्शन व अर्ज प्रक्रिया.', '/services'),
                      _serviceDetailCard(context, Icons.receipt_long, 'डिजिटल पावती', 'घरपट्टी आणि पाणीपट्टीची माहिती आता ऑनलाईन उपलब्ध असून अधिकृत डिजिटल पावती मिळवा.', '/services'),
                      _serviceDetailCard(context, Icons.track_changes, 'तक्रार निवारण', 'नागरिक आता आपल्या तक्रारी ऑनलाईन नोंदवू शकतात आणि त्याचे स्टेटस ट्रॅक करू शकतात.', '/contact'),
                      _serviceDetailCard(context, Icons.forum, 'व्हॉट्सॲप / एसएमएस सूचना', 'ग्रामपंचायत नोटिसा आणि ग्रामसभांची माहिती आता थेट तुमच्या मोबाईलवर व्हॉट्सॲपद्वारे मिळवा.', '/services'),
                      _serviceDetailCard(context, Icons.analytics, 'खर्चाची पारदर्शकता', 'ग्रामपंचायतीचा खर्च आणि विकास कामांची पारदर्शक माहिती सर्व ग्रामस्थांसाठी ऑनलाईन उपलब्ध.', '/services'),
                      _serviceDetailCard(context, Icons.checklist, 'लाभार्थी यादी', 'शासकीय योजनांची माहिती आणि पात्र लाभार्थ्यांची यादी आता एका क्लिकवर उपलब्ध.', '/services'),
                    ],
                  ),
                  
                  const SizedBox(height: 80),
                  
                  const Text(
                    'सरकारी योजना',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1e293b)),
                  ),
                  const SizedBox(height: 10),
                  Container(width: 80, height: 4, color: const Color(0xFFeab308)),
                  const SizedBox(height: 40),
                  
                  _schemeList(),
                ],
              ),
            ),
            
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  Widget _serviceDetailCard(BuildContext context, IconData icon, String title, String desc, String path) {
    return InkWell(
      onTap: () => context.go(path),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFf1f5f9)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFeff6ff), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: const Color(0xFF1d4ed8), size: 28),
            ),
            const SizedBox(height: 20),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF1e3a8a))),
            const SizedBox(height: 15),
            Expanded(
              child: Text(
                desc,
                style: const TextStyle(fontSize: 14, color: Color(0xFF64748b), height: 1.5),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(' अर्ज करा ', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                Icon(Icons.arrow_forward, size: 16, color: Theme.of(context).primaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _schemeList() {
    return Column(
      children: [
        _schemeItem('घरकुल योजना (प्रधानमंत्री आवास योजना)', 'बेघर ग्रामस्थांना हक्काचे घर मिळवून देण्यासाठी ही योजना आहे.'),
        _schemeItem('स्वच्छ भारत अभियान', 'शौचालय बांधकामासाठी अनुदान आणि गाव स्वच्छतेसाठी विविध उपक्रम.'),
        _schemeItem('महात्मा गांधी रोजगार हमी योजना (MGNREGA)', 'गावातील मजुरांना रोजगाराची हमी आणि विकास कामांत सहभाग.'),
        _schemeItem('जलजीवन मिशन', 'प्रत्येक घरापर्यंत शुद्ध पिण्याचे पाणी पोहोचवण्यासाठी योजना.'),
      ],
    );
  }

  Widget _schemeItem(String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFFfdfdfd),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFf1f5f9)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.stars, color: Color(0xFFeab308), size: 28),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1e293b))),
                const SizedBox(height: 8),
                Text(desc, style: const TextStyle(color: Color(0xFF64748b), fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
