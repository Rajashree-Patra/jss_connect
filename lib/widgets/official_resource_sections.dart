import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../screens/department_details_screen.dart';
import '../screens/department_web_view_screen.dart';
import '../screens/pdf_viewer_screen.dart';
import '../theme/jss_theme.dart';

class OfficialResource {
  final String title;
  final String url;
  final String? subtitle;
  final String? pdfAssetPath;
  final String? detailsAssetPath;
  final bool openInApp;

  const OfficialResource({
    required this.title,
    required this.url,
    this.subtitle,
    this.pdfAssetPath,
    this.detailsAssetPath,
    this.openInApp = false,
  });
}

class OfficialResourceGroup {
  final String title;
  final IconData icon;
  final List<OfficialResource> resources;

  const OfficialResourceGroup({
    required this.title,
    required this.icon,
    required this.resources,
  });
}

class OfficialResourceSections extends StatelessWidget {
  final List<OfficialResourceGroup> groups;

  const OfficialResourceSections({super.key, required this.groups});

  Future<void> _openResource(
    BuildContext context,
    OfficialResource resource,
  ) async {
    final uri = Uri.parse(resource.url);
    if (resource.detailsAssetPath != null) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => DepartmentDetailsScreen(
            title: resource.title,
            detailsAssetPath: resource.detailsAssetPath!,
          ),
        ),
      );
      return;
    }

    if (resource.pdfAssetPath != null) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => PdfViewerScreen.asset(
            title: resource.title,
            assetPath: resource.pdfAssetPath!,
          ),
        ),
      );
      return;
    }

    if (uri.path.toLowerCase().endsWith('.pdf')) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) =>
              PdfViewerScreen.network(title: resource.title, uri: uri),
        ),
      );
      return;
    }

    if (resource.openInApp) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) =>
              DepartmentWebViewScreen(title: resource.title, uri: uri),
        ),
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open ${resource.title}.')),
        );
      }
    } catch (error) {
      debugPrint('Could not open ${resource.url}: $error');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open ${resource.title}.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: groups.map((group) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: JSSColors.goldenAccent.withValues(alpha: 0.55),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              childrenPadding: const EdgeInsets.only(bottom: 8),
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(group.icon, color: JSSColors.primaryMaroon),
              ),
              iconColor: JSSColors.primaryMaroon,
              collapsedIconColor: JSSColors.primaryMaroon,
              title: Text(
                group.title,
                style: const TextStyle(
                  color: JSSColors.primaryMaroon,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              children: group.resources.map((resource) {
                final isPdf =
                    resource.detailsAssetPath == null &&
                    (resource.pdfAssetPath != null ||
                        (Uri.tryParse(resource.url)?.path
                                .toLowerCase()
                                .endsWith('.pdf') ??
                            false));
                return ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  leading: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      isPdf
                          ? Icons.picture_as_pdf_outlined
                          : resource.detailsAssetPath != null
                          ? Icons.info_outline
                          : Icons.open_in_new,
                      color: JSSColors.primaryMaroon,
                      size: 18,
                    ),
                  ),
                  title: Text(
                    resource.title,
                    style: const TextStyle(
                      color: JSSColors.textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: resource.subtitle == null
                      ? null
                      : Text(
                          resource.subtitle!,
                          style: const TextStyle(color: JSSColors.textMuted),
                        ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: JSSColors.goldenAccent,
                  ),
                  onTap: () => _openResource(context, resource),
                );
              }).toList(),
            ),
          ),
        );
      }).toList(),
    );
  }
}
