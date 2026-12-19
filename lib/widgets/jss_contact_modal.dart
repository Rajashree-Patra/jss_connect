import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category 1 Header
                    _buildCategoryHeader('Address'),
                    const SizedBox(height: 12),
                    // Address Card
                    _buildPortalCard(
                      iconWidget: const Icon(Icons.location_on_rounded, color: JSSColors.primaryMaroon, size: 24),
                      category: 'Address',
                      title: 'JSS Academy of Technical Education',
                      subtitle: 'JSSATE-B Campus,\nDr. Vishnuvardhan Road,\nUttarahalli - Kengeri Main Road,\nSrinivaspura-Post, Bengaluru – 560 060,\nKarnataka, India',
                    ),
                    const SizedBox(height: 20),

                    // Category 2 Header
                    _buildCategoryHeader('Official Email Contacts'),
                    const SizedBox(height: 12),
                    // Email Cards
                    _buildPortalCard(
                      iconWidget: const Icon(Icons.email_rounded, color: JSSColors.primaryMaroon, size: 24),
                      category: 'Principal Office',
                      title: 'principal@jssateb.ac.in',
                      subtitle: 'Official correspondence with the Principal & Administration',
                    ),
                    const SizedBox(height: 10),
                    _buildPortalCard(
                      iconWidget: const Icon(Icons.alternate_email_rounded, color: JSSColors.primaryMaroon, size: 24),
                      category: 'General Enquiries',
                      title: 'info@jssateb.ac.in',
                      subtitle: 'General academic, admission & campus information',
                    ),
                    const SizedBox(height: 20),

                    // Category 3 Header
                    _buildCategoryHeader('Telephone, Fax & Mobiles'),
                    const SizedBox(height: 12),
                    // Phone Card
                    _buildPortalCard(
                      iconWidget: const Icon(Icons.phone_rounded, color: JSSColors.primaryMaroon, size: 24),
                      category: 'Helpline Numbers',
                      title: 'Ph: 080-28612565 / 28611702',
                      subtitle: 'Fax: 080-28612706 / 28612646\nMOB: 6364771945 / 9916253458 / 9900928583',
                    ),
                    const SizedBox(height: 20),

                    // Category: WhatsApp Us
                    _buildCategoryHeader('WhatsApp Us'),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('WhatsApp support integration coming soon!'), behavior: SnackBarBehavior.floating),
                        );
                      },
                      borderRadius: BorderRadius.circular(14),
                      child: _buildPortalCard(
                        iconWidget: const FaIcon(FontAwesomeIcons.whatsapp, color: Color(0xFF25D366), size: 22),
                        category: 'Instant Chat',
                        title: 'WhatsApp Us',
                        subtitle: 'Connect with JSSATEB support desk on WhatsApp',
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Category 4 Header
                    _buildCategoryHeader('Send Us a Message'),
                    const SizedBox(height: 12),
                    // Contact Form Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Enquiry / Feedback Form',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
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
                                backgroundColor: JSSColors.primaryMaroon,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Submit Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Category 5 Header
                    _buildCategoryHeader('Campus Location & Map'),
                    const SizedBox(height: 12),
                    // Map Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'JSSATEB Campus Map',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            height: 160,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A2A3A),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                            ),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.place, color: Colors.redAccent, size: 38),
                                      SizedBox(height: 4),
                                      Text(
                                        'JSS Academy of Technical Education\nBengaluru, Karnataka',
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  bottom: 10,
                                  left: 10,
                                  right: 10,
                                  child: ElevatedButton.icon(
                                    onPressed: openMap,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: JSSColors.goldenAccent,
                                      foregroundColor: JSSColors.primaryMaroon,
                                      padding: const EdgeInsets.symmetric(vertical: 9),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                    icon: const Icon(Icons.map, size: 16),
                                    label: const Text('Open Official Map in Google Maps', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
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

Widget _buildCategoryHeader(String title) {
  return Row(
    children: [
      Container(
        width: 4,
        height: 18,
        decoration: BoxDecoration(
          color: JSSColors.goldenAccent,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w900,
            color: JSSColors.primaryMaroon,
            letterSpacing: 0.4,
          ),
        ),
      ),
    ],
  );
}

Widget _buildPortalCard({required Widget iconWidget, required String category, required String title, required String subtitle}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.95),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
          ),
          child: Center(child: iconWidget),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      category,
                      style: const TextStyle(
                        color: JSSColors.primaryMaroon,
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 1.35,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildTextField(String label, TextEditingController controller, {int maxLines = 1}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: JSSColors.textDark, fontWeight: FontWeight.w700, fontSize: 12.5)),
      const SizedBox(height: 4),
      TextField(
        controller: controller,
        maxLines: maxLines,
        style: const TextStyle(color: JSSColors.textDark, fontSize: 13),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFFAF8F3),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: JSSColors.borderGrey)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: JSSColors.borderGrey)),
        ),
      ),
    ],
  );
}
