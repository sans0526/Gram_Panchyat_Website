import 'package:flutter/material.dart';
import '../widgets/custom_header.dart';
import '../widgets/custom_footer.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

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
                color: Color(0xFFeff6ff),
                border: Border(bottom: BorderSide(color: Color(0xFFdbeafe))),
              ),
              child: Column(
                children: [
                  const Text(
                    'संपर्क साधा',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'आम्ही तुमच्या मदतीसाठी नेहमी उपलब्ध आहोत.',
                    style: TextStyle(fontSize: 18, color: const Color(0xFF64748b)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Content
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 60,
                horizontal: isMobile ? 20 : (width - 1100) / 2 > 0 ? (width - 1100) / 2 : 40,
              ),
              child: isMobile 
                ? Column(children: [_contactInfo(), const SizedBox(height: 50), _contactForm()])
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 1, child: _contactInfo()),
                      const SizedBox(width: 80),
                      Expanded(flex: 1, child: _contactForm()),
                    ],
                  ),
            ),
            
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  Widget _contactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'संपर्क माहिती',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1e293b)),
        ),
        const SizedBox(height: 30),
        _contactItem(Icons.location_on, 'पत्ता', 'ग्रामपंचायत कार्यालय, कुची,\nतालुका - वाळवा, जिल्हा - सांगली,\nमहाराष्ट्र - ४१६XXX'),
        _contactItem(Icons.phone, 'फोन', '+91 XXXX-XXXX-XXXX\n+91 YYYY-YYYY-YYYY'),
        _contactItem(Icons.email, 'ईमेल', 'info@kuchi.gov.in\nsarpanch@kuchi.gov.in'),
        _contactItem(Icons.access_time, 'वेळ', 'सोमवार ते शुक्रवार: १०:०० AM ते ५:०० PM\nशनिवार: १०:०० AM ते २:०० PM'),
      ],
    );
  }

  Widget _contactItem(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFeff6ff), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: const Color(0xFF1d4ed8), size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1e3a8a))),
                const SizedBox(height: 5),
                Text(value, style: const TextStyle(fontSize: 16, color: Color(0xFF475569), height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactForm() {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
        border: Border.all(color: const Color(0xFFf1f5f9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('तक्रार / सूचना पाठवा', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
          const SizedBox(height: 30),
          _textField('तुमचे नाव'),
          const SizedBox(height: 20),
          _textField('मोबाईल नंबर'),
          const SizedBox(height: 20),
          _textField('विषय'),
          const SizedBox(height: 20),
          _textField('तुमचा संदेश (तपशील)', maxLines: 5),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1d4ed8),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 60),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('संदेश पाठवा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _textField(String label, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF64748b)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFe2e8f0))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFF1d4ed8), width: 2)),
        filled: true,
        fillColor: const Color(0xFFf8fafc),
      ),
    );
  }
}
