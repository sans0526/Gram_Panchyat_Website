import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      color: const Color(0xFF0f172a),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      child: Column(
        children: [
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.start,
            children: [
              _footerColumn(
                'कुची ग्रामपंचायत',
                child: const Text(
                  'वाळवा तालुक्यातील एक प्रगत आणि आदर्श गाव. स्वच्छ, सुंदर आणि समृद्ध कुची.',
                  style: TextStyle(color: Color(0xFF94a3b8), height: 1.6),
                ),
                width: isMobile ? double.infinity : 250,
              ),
              _footerColumn(
                'लिंक्स',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _footerLink(context, 'मुख्यपृष्ठ', '/'),
                    _footerLink(context, 'ग्रामपंचायत विषयी', '/about'),
                    _footerLink(context, 'सेवा', '/services'),
                    _footerLink(context, 'सदस्य', '/members'),
                    _footerLink(context, 'दालन', '/gallery'),
                  ],
                ),
                width: isMobile ? 150 : 200,
              ),
              _footerColumn(
                'अधिक',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _footerLink(context, 'सूचना', '/notices'),
                    _footerLink(context, 'संपर्क', '/contact'),
                    _footerLink(context, 'तक्रार सादर करा', '/contact'),
                    _footerLink(context, 'गोपनीयता धोरण', '/'),
                  ],
                ),
                width: isMobile ? 150 : 200,
              ),
              _footerColumn(
                'संपर्क',
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('📍 कुची, वाळवा', style: TextStyle(color: Color(0xFF94a3b8))),
                    SizedBox(height: 8),
                    Text('📞 +91 XXXX-XXXX-XXXX', style: TextStyle(color: Color(0xFF94a3b8))),
                    SizedBox(height: 8),
                    Text('📧 info@kuchi.gov.in', style: TextStyle(color: Color(0xFF94a3b8))),
                    SizedBox(height: 8),
                    Text('सोम - शुक्र: 10 AM - 5 PM', style: TextStyle(color: Color(0xFF94a3b8))),
                  ],
                ),
                width: isMobile ? double.infinity : 250,
              ),
            ],
          ),
          const SizedBox(height: 40),
          const Divider(color: Color(0xFF1e293b)),
          const SizedBox(height: 20),
          const Text(
            '© 2026 कुची ग्रामपंचायत. सर्व हक्क राखीव. | Technology Partner: TECHSPOT INFOTECH LLP',
            style: TextStyle(color: Color(0xFF64748b), fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'ही अधिकृत ग्रामपंचायत माहिती वेबसाईट आहे.',
            style: TextStyle(color: Color(0xFF475569), fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _footerColumn(String title, {required Widget child, required double width}) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFfacc15),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _footerLink(BuildContext context, String title, String path) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => context.go(path),
        child: Text(
          title,
          style: const TextStyle(color: Color(0xFF94a3b8), fontSize: 14),
        ),
      ),
    );
  }
}
