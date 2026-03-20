import 'package:flutter/material.dart';
import '../../widgets/custom_header.dart';
import '../../widgets/custom_footer.dart';

class BirthCertificateForm extends StatefulWidget {
  const BirthCertificateForm({super.key});

  @override
  State<BirthCertificateForm> createState() => _BirthCertificateFormState();
}

class _BirthCertificateFormState extends State<BirthCertificateForm> {
  final _formKey = GlobalKey<FormState>();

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
            
            // Header Section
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
                    'जन्म दाखला अर्ज',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1e3a8a)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'कृपया खालील फॉर्म अचूक भरा.',
                    style: TextStyle(fontSize: 16, color: const Color(0xFF64748b)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Form Section
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 60,
                horizontal: isMobile ? 20 : (width - 800) / 2 > 0 ? (width - 800) / 2 : 40,
              ),
              child: Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
                  border: Border.all(color: const Color(0xFFf1f5f9)),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('बालकाची माहिती', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
                      const SizedBox(height: 25),
                      _buildTextField('बालकाचे पूर्ण नाव (मराठीत)'),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(child: _buildTextField('जन्मतारीख', icon: Icons.calendar_today)),
                          const SizedBox(width: 20),
                          Expanded(child: _buildTextField('जन्म वेळ')),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildTextField('जन्माचे ठिकाण (रुग्णालय/घर)'),
                      
                      const SizedBox(height: 40),
                      const Text('आई-वडिलांची माहिती', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
                      const SizedBox(height: 25),
                      _buildTextField('वडिलांचे पूर्ण नाव'),
                      const SizedBox(height: 20),
                      _buildTextField('आईचे पूर्ण नाव'),
                      const SizedBox(height: 20),
                      _buildTextField('आधार कार्ड क्रमांक'),
                      
                      const SizedBox(height: 40),
                      const Text('संपर्क माहिती', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
                      const SizedBox(height: 25),
                      _buildTextField('मोबाईल नंबर'),
                      const SizedBox(height: 20),
                      _buildTextField('कायमचा पत्ता', maxLines: 3),
                      
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('अर्ज यशस्वीरित्या सादर केला! लवकरच संपर्क साधला जाईल.')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1d4ed8),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 60),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('अर्ज सादर करा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const CustomFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, {IconData? icon, int maxLines = 1}) {
    return TextFormField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon, color: const Color(0xFF64748b)) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFe2e8f0))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFe2e8f0))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF1d4ed8), width: 2)),
        filled: true,
        fillColor: const Color(0xFFf8fafc),
      ),
    );
  }
}
