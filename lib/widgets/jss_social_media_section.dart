import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';

class JSSSocialMediaSection extends StatelessWidget {
  const JSSSocialMediaSection({super.key});

  Future<void> _openSocial(String url, BuildContext context) async {
    final uri = Uri.tryParse(url);

    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Social media link not added yet'),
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
          ),
        );
      }
    } catch (e) {
      debugPrint('URL ERROR: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final socialLinks = <_SocialLink>[
      _SocialLink(
        name: 'Instagram',
        icon: FontAwesomeIcons.instagram,
        url: 'https://www.instagram.com/jssateb_official?igshid=9lf6qi33aib',
      ),
      _SocialLink(
        name: 'Facebook',
        icon: FontAwesomeIcons.facebook,
        url: 'https://www.facebook.com/people/Jssateb_official/100065592068834/#',
      ),
      _SocialLink(
        name: 'LinkedIn',
        icon: FontAwesomeIcons.linkedin,
        url: 'https://www.linkedin.com/in/jssateb-bengaluru-3a432520a',
      ),
      _SocialLink(
        name: 'YouTube',
        icon: FontAwesomeIcons.youtube,
        url: 'https://www.youtube.com/channel/UCGk3qEdTLW9TPS35TTC5Dtg',
      ),
    ];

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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: socialLinks.map((social) {
            return InkWell(
              onTap: () => _openSocial(social.url, context),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FaIcon(
                      social.icon,
                      color: JSSColors.goldenAccent,
                      size: 22,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      social.name,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SocialLink {
  final String name;
  final FaIconData icon;
  final String url;

  const _SocialLink({
    required this.name,
    required this.icon,
    required this.url,
  });
}
