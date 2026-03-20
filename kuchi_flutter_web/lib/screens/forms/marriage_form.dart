import 'package:flutter/material.dart';
import '../../widgets/custom_header.dart';
import '../../widgets/custom_footer.dart';

class MarriageRegistrationForm extends StatefulWidget {
  const MarriageRegistrationForm({super.key});

  @override
  State<MarriageRegistrationForm> createState() => _MarriageRegistrationFormState();
}

class _MarriageRegistrationFormState extends State<MarriageRegistrationForm> {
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
                color: Color(0xFFfff1f2),
                border: Border(bottom: BorderSide(color: Color(0xFFffe4e6))),
              ),
              child: Column(
                children: [
                   const Icon(Icons.favorite, color: Color(0xFFe11d48), size: 40),
                   const SizedBox(height: 10),
                  const Text(
                    'विवाह नोंदणी अर्ज',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF9f1239)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'वधू आणि वराची माहिती अचूक भरा.',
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
                horizontal: isMobile ? 20 : (width - 1000) / 2 > 0 ? (width - 1000) / 2 : 40,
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
                    children: [
                      if (!isMobile)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildGroomSection()),
                            const SizedBox(width: 40),
                            Expanded(child: _buildBrideSection()),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _buildGroomSection(),
                            const SizedBox(height: 40),
                            _buildBrideSection(),
                          ],
                        ),
                      
                      const SizedBox(height: 40),
                      const Divider(),
                      const SizedBox(height: 30),
                      
                      const Text('विवाहाची माहिती', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
                      const SizedBox(height: 25),
                      Row(
                        children: [
                          Expanded(child: _buildTextField('विवाह दिनांक', icon: Icons.calendar_today)),
                          const SizedBox(width: 20),
                          Expanded(child: _buildTextField('विवाहाचे ठिकाण')),
                        ],
                      ),
                      
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('नोंदणी अर्ज यशस्वीरित्या सादर केला!')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFe11d48),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 60),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('नोंदणी अर्ज सादर करा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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

  Widget _buildGroomSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('वराची माहिती (Groom)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
        const SizedBox(height: 25),
        _buildTextField('वराचे पूर्ण नाव'),
        const SizedBox(height: 20),
        _buildTextField('जन्म तारीख'),
        const SizedBox(height: 20),
        _buildTextField('आधार कार्ड क्रमांक'),
        const SizedBox(height: 20),
        _buildTextField('पत्ता', maxLines: 2),
      ],
    );
  }

  Widget _buildBrideSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('वधूची माहिती (Bride)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1e293b))),
        const SizedBox(height: 25),
        _buildTextField('वधूचे पूर्ण नाव'),
        const SizedBox(height: 20),
        _buildTextField('जन्म तारीख'),
        const SizedBox(height: 20),
        _buildTextField('आधार कार्ड क्रमांक'),
        const SizedBox(height: 20),
        _buildTextField('पत्ता', maxLines: 2),
      ],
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
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const Color(0xFFe11d48) == Colors.transparent ? BorderSide() : BorderSide(color: const Color(0xFFe11d48), width: 2)),
        filled: true,
        fillColor: const Color(0xFFfcfcfc),
      ),
    );
  }
}
