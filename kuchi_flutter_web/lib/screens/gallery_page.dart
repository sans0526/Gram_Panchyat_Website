import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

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
                    'छायाचित्र दालन (Gallery)',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'कुची गावातील विकासकामे आणि सांस्कृतिक कार्यक्रमांची झलक.',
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
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? (width < 600 ? 1 : 2) : 3,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 4 / 3,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.blueGrey[200],
                      borderRadius: BorderRadius.circular(15),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/banner.png'), // Placeholder using existing banner
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                        ),
                      ),
                      padding: const EdgeInsets.all(20),
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        'विकास काम - भाग ${index + 1}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            const CustomFooter(),
          ],
        ),
      ),
    );
  }
}
