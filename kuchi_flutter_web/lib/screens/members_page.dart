import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';

class MembersPage extends StatelessWidget {
  const MembersPage({super.key});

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
                    'ग्रामपंचायत सदस्य',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'कुची गावाच्या विकासासाठी कटिबद्ध असलेले आमचे लोकप्रतिनिधी (२०२१ - २०२६)',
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
                  // Sarpanch & Upsarpanch
                  Wrap(
                    spacing: 30,
                    runSpacing: 30,
                    alignment: WrapAlignment.center,
                    children: [
                      _memberCard('श्री. विलासराव पाटील', 'सरपंच', true),
                      _memberCard('सौ. लताताई मोहिते', 'उपसरपंच', true),
                    ],
                  ),
                  
                  const SizedBox(height: 80),
                  
                  const Text(
                    'सन्माननीय सदस्य',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1e293b)),
                  ),
                  const SizedBox(height: 10),
                  Container(width: 100, height: 4, color: const Color(0xFFeab308)),
                  const SizedBox(height: 50),
                  
                  // Other Members
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: isMobile ? (width < 600 ? 1 : 2) : 4,
                    crossAxisSpacing: 25,
                    mainAxisSpacing: 25,
                    childAspectRatio: 0.75,
                    children: [
                      _memberCard('श्री. आनंद पाटील', 'सदस्य (वॉर्ड १)', false),
                      _memberCard('सौ. सुनिता देसाई', 'सदस्य (वॉर्ड १)', false),
                      _memberCard('श्री. रमेश जाधव', 'सदस्य (वॉर्ड २)', false),
                      _memberCard('सौ. कोमल कवाळे', 'सदस्य (वॉर्ड २)', false),
                      _memberCard('श्री. संजय थोरात', 'सदस्य (वॉर्ड ३)', false),
                      _memberCard('सौ. प्रियांका मोहिते', 'सदस्य (वॉर्ड ३)', false),
                      _memberCard('श्री. विकास साळुंखे', 'सदस्य (वॉर्ड ४)', false),
                      _memberCard('सौ. वर्षा पवार', 'सदस्य (वॉर्ड ४)', false),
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
}

Widget _memberCard(String name, String role, bool isLeader) {
  return Container(
    width: isLeader ? 400 : null,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: isLeader ? const Color(0xFF1d4ed8) : const Color(0xFFf1f5f9), width: isLeader ? 2 : 1),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
    ),
    child: Column(
      children: [
        Container(
          height: isLeader ? 120 : 80,
          decoration: BoxDecoration(
            color: isLeader ? const Color(0xFFeff6ff) : const Color(0xFFf8fafc),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Center(
            child: CircleAvatar(
              radius: isLeader ? 50 : 35,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: isLeader ? 60 : 40, color: Colors.blueGrey[300]),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(name, style: TextStyle(fontSize: isLeader ? 24 : 18, fontWeight: FontWeight.bold, color: const Color(0xFF1e293b))),
              const SizedBox(height: 5),
              Text(role, style: TextStyle(fontSize: isLeader ? 18 : 16, fontWeight: FontWeight.w500, color: const Color(0xFF1d4ed8))),
            ],
          ),
        ),
      ],
    ),
  );
}
