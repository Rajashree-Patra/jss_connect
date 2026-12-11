import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import 'jss_geometric_background.dart';

void showJssContactModal(BuildContext context) {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final messageController = TextEditingController();

  Future<void> openMap() async {
    final uri = Uri.parse('https://www.google.com/maps/place/JSS+Academy+Of+Technical+Education/@12.9030832,77.5022042,808m/data=!3m2!1e3!4b1!4m6!3m5!1s0x3bae15a006e15e11:0xa3427875cea82218!8m2!3d12.903078!4d77.5047791!16s%2Fm%2F026qy8t?authuser=0&entry=ttu&g_ep=EgoyMDI2MTIwMi4wIKXMDSoASAFQAw%3D%3D');
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Map error: $e');
    }
  }

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      height: MediaQuery.of(context).size.height * 0.90,
      decoration: BoxDecoration(
        color: JSSColors.background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: JSSGeometricBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Contact Us & Campus Location',
                    style: TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                      border: Border.all(color: JSSColors.goldenAccent, width: 1.2),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: JSSColors.primaryMaroon, size: 20),
                      tooltip: 'Close',
                      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: JSSColors.goldenAccent, height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Address Card (Maroon Card)
                    _buildMaroonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(Icons.location_on, color: JSSColors.goldenAccent, size: 28),
                          const SizedBox(height: 8),
                          const Text('ADDRESS', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: JSSColors.goldenAccent, letterSpacing: 0.8)),
                          const SizedBox(height: 6),
                          const Text(
                            'JSS Academy of Technical Education\n'
                            'JSSATE-B Campus,\n'
                            'Dr. Vishnuvardhan Road,\n'
                            'Uttarahalli - Kengeri Main Road,\n'
                            'Srinivaspura-Post, Bengaluru – 560 060,\n'
                            'Karnataka, India',
                            style: TextStyle(color: Colors.white, fontSize: 12.5, height: 1.45, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 2. Email Card (Maroon Card)
                    _buildMaroonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(Icons.email, color: JSSColors.goldenAccent, size: 26),
                          const SizedBox(height: 6),
                          const Text('E-MAIL', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: JSSColors.goldenAccent, letterSpacing: 0.8)),
                          const SizedBox(height: 6),
                          const Text(
                            'info@jssateb.ac.in\n'
                            'principal@jssateb.ac.in',
                            style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 3. Phone Card (Maroon Card)
                    _buildMaroonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(Icons.phone, color: JSSColors.goldenAccent, size: 26),
                          const SizedBox(height: 6),
                          const Text('PHONE', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: JSSColors.goldenAccent, letterSpacing: 0.8)),
                          const SizedBox(height: 6),
                          const Text(
                            'Ph: 080-28612565 / 28611702\n'
                            'Fax: 080-28612706 / 28612646\n'
                            'MOB: 6364771945 / 9916253458 / 9900928583',
                            style: TextStyle(color: Colors.white, fontSize: 11.5, height: 1.4, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 4. Contact Form Card (Maroon Card)
                    _buildMaroonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Send Us a Message', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 15)),
                          const SizedBox(height: 12),
                          _buildTextField('Name :', nameController),
                          const SizedBox(height: 10),
                          _buildTextField('Email :', emailController),
                          const SizedBox(height: 10),
                          _buildTextField('Phone :', phoneController),
                          const SizedBox(height: 10),
                          _buildTextField('Message :', messageController, maxLines: 3),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Message sent successfully to JSSATEB Admin!'), behavior: SnackBarBehavior.floating),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: JSSColors.goldenAccent,
                                foregroundColor: JSSColors.primaryMaroon,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Submit Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 5. Campus Map Card (Maroon Card)
                    _buildMaroonCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Campus Location & Directions', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 15)),
                          const SizedBox(height: 10),
                          Container(
                            height: 170,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A2A3A),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                            ),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.place, color: Colors.redAccent, size: 42),
                                      const SizedBox(height: 6),
                                      const Text(
                                        'JSS Academy of Technical Education\nBengaluru, Karnataka',
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12.5),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  bottom: 12,
                                  left: 12,
                                  right: 12,
                                  child: ElevatedButton.icon(
                                    onPressed: openMap,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: JSSColors.goldenAccent,
                                      foregroundColor: JSSColors.primaryMaroon,
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                    icon: const Icon(Icons.map, size: 18),
                                    label: const Text('Open Official Map in Google Maps', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildMaroonCard({required Widget child}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: JSSColors.primaryMaroon.withValues(alpha: 0.90),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: JSSColors.goldenAccent, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.15),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: child,
  );
}

Widget _buildTextField(String label, TextEditingController controller, {int maxLines = 1}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12.5)),
      const SizedBox(height: 4),
      TextField(
        controller: controller,
        maxLines: maxLines,
        style: const TextStyle(color: JSSColors.textDark, fontSize: 13),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        ),
      ),
    ],
  );
}
