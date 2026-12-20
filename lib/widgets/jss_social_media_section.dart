import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';

class JSSSocialMediaSection extends StatelessWidget {
  const JSSSocialMediaSection({super.key});

  Future<void> _openSocial(String name, String url, BuildContext context) async {
    final uri = Uri.tryParse(url);

    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(name == 'WhatsApp' ? 'WhatsApp support integration coming soon!' : 'Social media link not added yet'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    try {
      final result = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!result && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open this link'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('URL ERROR: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Connect With JSSATEB',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14.5,
            color: JSSColors.goldenAccent,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Follow our official social media channels for campus updates and events.',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 14),
        // Top Row: 3 items (Instagram, Facebook, LinkedIn)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: _buildSocialButton('Instagram', FontAwesomeIcons.instagram, 'https://www.instagram.com/jssateb_official?igshid=9lf6qi33aib', context)),
            const SizedBox(width: 8),
            Expanded(child: _buildSocialButton('Facebook', FontAwesomeIcons.facebook, 'https://www.facebook.com/people/Jssateb_official/100065592068834/#', context)),
            const SizedBox(width: 8),
            Expanded(child: _buildSocialButton('LinkedIn', FontAwesomeIcons.linkedin, 'https://www.linkedin.com/in/jssateb-bengaluru-3a432520a', context)),
          ],
        ),
        const SizedBox(height: 10),
        // Bottom Row: 2 items positioned in between (YouTube between Insta & FB, WhatsApp between FB & LinkedIn)
        Row(
          children: [
            const Expanded(child: SizedBox()),
            Expanded(
              flex: 2,
              child: _buildSocialButton('YouTube', FontAwesomeIcons.youtube, 'https://www.youtube.com/channel/UCGk3qEdTLW9TPS35TTC5Dtg', context),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: _buildSocialButton('WhatsApp', FontAwesomeIcons.whatsapp, '', context),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(String name, FaIconData icon, String url, BuildContext context) {
    return InkWell(
      onTap: () => _openSocial(name, url, context),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              icon,
              color: JSSColors.goldenAccent, // App theme gold color
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              name,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
