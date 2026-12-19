import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class DepartmentDetailsScreen extends StatefulWidget {
  final String title;
  final String detailsAssetPath;

  const DepartmentDetailsScreen({
    super.key,
    required this.title,
    required this.detailsAssetPath,
  });

  @override
  State<DepartmentDetailsScreen> createState() =>
      _DepartmentDetailsScreenState();
}

class _DepartmentDetailsScreenState extends State<DepartmentDetailsScreen> {
  late final Future<_DepartmentProfile> _profile = rootBundle
      .loadString(widget.detailsAssetPath)
      .then(
        (source) => _DepartmentProfile.parse(
          title: widget.title,
          assetPath: widget.detailsAssetPath,
          source: source,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.primaryMaroon,
        foregroundColor: Colors.white,
        title: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: JSSGeometricBackground(
        child: FutureBuilder<_DepartmentProfile>(
          future: _profile,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(
                child: Text('Department details are unavailable right now.'),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return _DepartmentProfileView(profile: snapshot.data!);
          },
        ),
      ),
    );
  }
}

class _DepartmentProfileView extends StatelessWidget {
  final _DepartmentProfile profile;

  const _DepartmentProfileView({required this.profile});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        _DepartmentOverviewCard(profile: profile),
        if (profile.headOfDepartment != null) ...[
          const SizedBox(height: 12),
          _HeadOfDepartmentCard(leader: profile.headOfDepartment!),
        ],
        const SizedBox(height: 18),
        const _SectionHeading(
          title: 'Department information',
          subtitle: 'A concise guide to the department and its facilities',
        ),
        if (profile.introduction.isNotEmpty)
          _InformationSection(
            title: 'About the department',
            icon: Icons.account_balance_outlined,
            body: profile.introduction,
            initiallyExpanded: true,
          ),
        if (profile.vision.isNotEmpty)
          _InformationSection(
            title: 'Vision',
            icon: Icons.visibility_outlined,
            body: profile.vision,
          ),
        if (profile.mission.isNotEmpty)
          _InformationSection(
            title: 'Mission',
            icon: Icons.flag_outlined,
            body: profile.mission,
          ),
        if (profile.facilities.isNotEmpty)
          _InformationSection(
            title: 'Facilities',
            icon: Icons.science_outlined,
            body: profile.facilities,
          ),
        if (profile.departmentInformationEmpty)
          const _InformationSection(
            title: 'Department information',
            icon: Icons.info_outline,
            body: 'The department has not published an overview in the available profile.',
            initiallyExpanded: true,
          ),
        const SizedBox(height: 18),
        _SectionHeading(
          title: 'Faculty',
          subtitle: profile.faculty.isEmpty
              ? 'Faculty profiles are not available in the current department record'
              : '${profile.faculty.length} faculty profiles',
        ),
        if (profile.faculty.isEmpty)
          const _EmptyFacultyCard()
        else
          ...profile.faculty.map(
            (member) => _FacultyResumeCard(member: member),
          ),
      ],
    );
  }
}

class _DepartmentOverviewCard extends StatelessWidget {
  final _DepartmentProfile profile;

  const _DepartmentOverviewCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    final badges = [
      if (profile.program.isNotEmpty) profile.program,
      if (profile.intake.isNotEmpty) 'Intake: ${profile.intake}',
    ];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            profile.title,
            style: const TextStyle(
              color: JSSColors.primaryMaroon,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Department profile',
            style: TextStyle(
              color: JSSColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (badges.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: badges
                  .map((badge) => _InfoBadge(label: badge))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _HeadOfDepartmentCard extends StatelessWidget {
  final _DepartmentLeader leader;

  const _HeadOfDepartmentCard({required this.leader});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _InitialAvatar(name: 'Head of Department', size: 52),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Head of Department',
                  style: TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  leader.name,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (leader.designation.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    leader.designation,
                    style: const TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 13,
                      height: 1.35,
                    ),
                  ),
                ],
                if (leader.email.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _ContactLine(icon: Icons.mail_outline, value: leader.email),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: JSSColors.primaryMaroon,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: const TextStyle(
              color: JSSColors.textMuted,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _InformationSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final String body;
  final bool initiallyExpanded;

  const _InformationSection({
    required this.title,
    required this.icon,
    required this.body,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: _cardDecoration(),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Icon(icon, color: JSSColors.primaryMaroon),
          iconColor: JSSColors.primaryMaroon,
          collapsedIconColor: JSSColors.primaryMaroon,
          title: Text(
            title,
            style: const TextStyle(
              color: JSSColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          children: [_InformationBody(body: body)],
        ),
      ),
    );
  }
}

class _InformationBody extends StatelessWidget {
  final String body;

  const _InformationBody({required this.body});

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (final rawLine in body.split('\n')) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;

      final segments = line
          .split(RegExp(r'\s*•\s*'))
          .where((part) => part.trim().isNotEmpty);
      for (final rawSegment in segments) {
        final segment = rawSegment.trim();
        final colon = segment.indexOf(':');
        final isLabel = colon > 0 && colon < 48;

        if (isLabel) {
          final label = segment.substring(0, colon).trim();
          final value = segment.substring(colon + 1).trim();
          items.add(
            Padding(
              padding: const EdgeInsets.only(top: 9, bottom: 3),
              child: Text(
                label,
                style: const TextStyle(
                  color: JSSColors.primaryMaroon,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          );
          if (value.isNotEmpty) {
            items.add(_bodyText(value, bullet: false));
          }
        } else {
          items.add(_bodyText(segment, bullet: line.contains('•')));
        }
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items,
      ),
    );
  }

  Widget _bodyText(String text, {required bool bullet}) {
    final style = const TextStyle(
      color: JSSColors.textDark,
      fontSize: 14,
      height: 1.5,
    );
    if (!bullet) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: SelectableText(text, style: style),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 1, right: 8),
            child: Icon(Icons.circle, size: 6, color: JSSColors.primaryMaroon),
          ),
          Expanded(child: SelectableText(text, style: style)),
        ],
      ),
    );
  }
}

class _FacultyResumeCard extends StatelessWidget {
  final _FacultyProfile member;

  const _FacultyResumeCard({required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: _cardDecoration(),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
          leading: _FacultyPortrait(member: member),
          title: Text(
            member.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: JSSColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
              height: 1.25,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.designation.isEmpty ? 'Faculty' : member.designation,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 12.5,
                    height: 1.3,
                  ),
                ),
                if (member.education.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Text(
                    member.education.join('  •  '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
          iconColor: JSSColors.primaryMaroon,
          collapsedIconColor: JSSColors.primaryMaroon,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 12),
            if (member.summary.isNotEmpty)
              _ResumeSection(title: 'Profile', body: member.summary),
            if (member.experience.isNotEmpty)
              _ResumeSection(title: 'Experience', body: member.experience),
            if (member.education.isNotEmpty)
              _ResumeListSection(title: 'Education', items: member.education),
            if (member.research.isNotEmpty)
              _ResumeSection(
                title: 'Research interests',
                body: member.research,
              ),
            if (member.teaching.isNotEmpty)
              _ResumeSection(title: 'Teaching areas', body: member.teaching),
            if (member.highlights.isNotEmpty)
              _ResumeListSection(
                title: 'Selected achievements',
                items: member.highlights,
              ),
            if (member.email.isNotEmpty)
              _ContactLine(icon: Icons.mail_outline, value: member.email),
            if (member.phone.isNotEmpty)
              _ContactLine(icon: Icons.phone_outlined, value: member.phone),
            if (member.joiningDate.isNotEmpty)
              _ContactLine(
                icon: Icons.calendar_today_outlined,
                value: 'Joined JSSATEB: ${member.joiningDate}',
              ),
            if (member.isMinimal)
              const Text(
                'The available source includes only the published staff-directory details.',
                style: TextStyle(
                  color: JSSColors.textMuted,
                  fontSize: 12.5,
                  height: 1.45,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FacultyPortrait extends StatelessWidget {
  final _FacultyProfile member;

  const _FacultyPortrait({required this.member});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 62,
        height: 72,
        child: member.portraitPath == null
            ? _InitialAvatar(name: member.name, size: 62)
            : Image.asset(
                member.portraitPath!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    _InitialAvatar(name: member.name, size: 62),
              ),
      ),
    );
  }
}

class _InitialAvatar extends StatelessWidget {
  final String name;
  final double size;

  const _InitialAvatar({required this.name, this.size = 52});

  @override
  Widget build(BuildContext context) {
    final initials = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty && !_honorifics.contains(part))
        .take(2)
        .map((part) => part.substring(0, 1).toUpperCase())
        .join();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        initials.isEmpty ? 'J' : initials,
        style: TextStyle(
          color: JSSColors.primaryMaroon,
          fontSize: size * 0.31,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _InfoBadge extends StatelessWidget {
  final String label;

  const _InfoBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: JSSColors.primaryMaroon,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ResumeSection extends StatelessWidget {
  final String title;
  final String body;

  const _ResumeSection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ResumeLabel(title: title),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(
              color: JSSColors.textDark,
              fontSize: 13,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResumeListSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const _ResumeListSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ResumeLabel(title: title),
          const SizedBox(height: 5),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '•  ',
                    style: TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: JSSColors.textDark,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResumeLabel extends StatelessWidget {
  final String title;

  const _ResumeLabel({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        color: JSSColors.primaryMaroon,
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.65,
      ),
    );
  }
}

class _ContactLine extends StatelessWidget {
  final IconData icon;
  final String value;

  const _ContactLine({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: JSSColors.primaryMaroon),
          const SizedBox(width: 8),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(
                color: JSSColors.textDark,
                fontSize: 12.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyFacultyCard extends StatelessWidget {
  const _EmptyFacultyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: const Text(
        'Faculty information is not available in the department source yet.',
        style: TextStyle(
          color: JSSColors.textMuted,
          fontSize: 13,
          height: 1.45,
        ),
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white.withValues(alpha: 0.97),
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.55)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.035),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );
}

const Set<String> _honorifics = {
  'Dr.',
  'Dr',
  'Mr.',
  'Mr',
  'Mrs.',
  'Mrs',
  'Ms.',
  'Ms',
  'Prof.',
  'Prof',
};

class _DepartmentProfile {
  final String title;
  final String assetSlug;
  final String program;
  final String intake;
  final String introduction;
  final String vision;
  final String mission;
  final String facilities;
  final _DepartmentLeader? headOfDepartment;
  final List<_FacultyProfile> faculty;

  const _DepartmentProfile({
    required this.title,
    required this.assetSlug,
    required this.program,
    required this.intake,
    required this.introduction,
    required this.vision,
    required this.mission,
    required this.facilities,
    required this.headOfDepartment,
    required this.faculty,
  });

  bool get departmentInformationEmpty =>
      introduction.isEmpty &&
      vision.isEmpty &&
      mission.isEmpty &&
      facilities.isEmpty;

  factory _DepartmentProfile.parse({
    required String title,
    required String assetPath,
    required String source,
  }) {
    final slug = assetPath
        .split('/')
        .last
        .replaceFirst(RegExp(r'\.txt$', caseSensitive: false), '');
    final cleanSource = source.replaceAll('\r', '').replaceAll('\f', '\n');
    final normalized = cleanSource.replaceAll(RegExp(r'\n{3,}'), '\n\n');
    final introduction = _extractSection(
      normalized,
      startPattern: r'^\s*Introduction\s*$',
      endPattern: r'^\s*Message\s+From\s+HOD\s*$',
    );
    final vision = _extractSection(
      normalized,
      startPattern: r'^\s*Vision\s*$',
      endPattern: r'^\s*Mission\s*$',
    );
    final mission = _extractSection(
      normalized,
      startPattern: r'^\s*Mission\s*$',
      endPattern: r'^\s*(?:Program Educational Objectives|Program Specific Outcomes|Program Outcomes)\b',
    );
    final facilities = _extractSection(
      normalized,
      startPattern: r'^\s*(?:Details of Lab facilities|Details on Lab facilities|Infrastructure and Facilities)\s*$',
      endPattern: r'^\s*(?:Class ?Rooms?|Seminar|Department Library|Photo Gallery|Teaching Faculty|Tecahing Faculty)\b',
    );
    final leader = _parseLeader(normalized);
    final profiles = _parseFacultyProfiles(normalized, slug);
    final directory = _parseFacultyDirectory(normalized, slug);
    final faculty = _mergeFaculty(directory, profiles);

    final programLines = normalized
        .split('\n')
        .map(_cleanLine)
        .where(
          (line) =>
              line.isNotEmpty &&
              RegExp(
                r'NBA|Accredit|UG Program|PG Program|Intake',
                caseSensitive: false,
              ).hasMatch(line),
        )
        .take(2)
        .toList();
    final intakeMatch = RegExp(
      r'\bintake\s*(?:of|:)?\s*(\d{1,3})\b',
      caseSensitive: false,
    ).firstMatch(normalized);

    return _DepartmentProfile(
      title: title,
      assetSlug: slug,
      program: programLines.isEmpty ? '' : programLines.first,
      intake: intakeMatch?.group(1) ?? '',
      introduction: _limitText(_cleanSection(introduction), 1200),
      vision: _cleanSection(vision),
      mission: _cleanSection(mission),
      facilities: _limitText(_cleanSection(facilities), 1200),
      headOfDepartment: leader,
      faculty: faculty,
    );
  }
}

class _DepartmentLeader {
  final String name;
  final String designation;
  final String email;

  const _DepartmentLeader({
    required this.name,
    required this.designation,
    required this.email,
  });
}

class _FacultyProfile {
  final String name;
  final String designation;
  final String email;
  final String phone;
  final String joiningDate;
  final String experience;
  final String summary;
  final String research;
  final String teaching;
  final List<String> education;
  final List<String> highlights;
  final String? portraitPath;
  final bool isMinimal;

  const _FacultyProfile({
    required this.name,
    required this.designation,
    required this.email,
    required this.phone,
    required this.joiningDate,
    required this.experience,
    required this.summary,
    required this.research,
    required this.teaching,
    required this.education,
    required this.highlights,
    required this.portraitPath,
    required this.isMinimal,
  });

  factory _FacultyProfile.fromDetails({
    required String name,
    required String designation,
    required String email,
    required String phone,
    required String joiningDate,
    required String experience,
    required String summary,
    required String research,
    required String teaching,
    required List<String> education,
    required List<String> highlights,
    required String? portraitPath,
  }) {
    return _FacultyProfile(
      name: name,
      designation: designation,
      email: email,
      phone: phone,
      joiningDate: joiningDate,
      experience: experience,
      summary: summary,
      research: research,
      teaching: teaching,
      education: education,
      highlights: highlights,
      portraitPath: portraitPath,
      isMinimal:
          summary.isEmpty &&
          experience.isEmpty &&
          education.isEmpty &&
          research.isEmpty &&
          teaching.isEmpty &&
          highlights.isEmpty,
    );
  }

  _FacultyProfile withPortrait(String? path) => _FacultyProfile.fromDetails(
    name: name,
    designation: designation,
    email: email,
    phone: phone,
    joiningDate: joiningDate,
    experience: experience,
    summary: summary,
    research: research,
    teaching: teaching,
    education: education,
    highlights: highlights,
    portraitPath: path,
  );
}

String _extractSection(
  String source, {
  required String startPattern,
  required String endPattern,
}) {
  final start = RegExp(
    startPattern,
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(source);
  if (start == null) return '';
  final contentStart = start.end;
  final remaining = source.substring(contentStart);
  final end = RegExp(
    endPattern,
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(remaining);
  return remaining.substring(0, end?.start ?? remaining.length);
}

String _cleanSection(String raw) {
  final output = <String>[];
  var paragraph = <String>[];

  void flushParagraph() {
    if (paragraph.isEmpty) return;
    output.add(paragraph.join(' ').trim());
    paragraph = <String>[];
  }

  for (final rawLine in raw.replaceAll('\f', '\n').split('\n')) {
    var line = _cleanLine(rawLine);
    if (line.isEmpty) {
      flushParagraph();
      continue;
    }
    if (RegExp(r'^[-_=|#]+$').hasMatch(line)) continue;
    if (line.contains('@') && line.toLowerCase().contains('jssateb')) continue;

    line = line
        .replaceAll(RegExp(r'\s*\|\s*\|?\s*'), ' — ')
        .replaceAll(RegExp(r'^\?\s*'), '• ')
        .trim();

    // The downloaded department pages wrap paragraphs at arbitrary widths.
    // Join those lines, but keep labeled topics and list items as separate rows.
    line = line.replaceAllMapped(
      RegExp(
        r'\s+(?=(?:Curricular Aspects|Teaching-Learning(?: & Evaluation)?|Research, Innovations & Collaboration|Student Support and Progression):)',
        caseSensitive: false,
      ),
      (_) => '\n',
    );
    final segments = line
        .replaceAll(RegExp(r'\s*•\s*'), '\n• ')
        .split('\n')
        .map((part) => part.trim())
        .where((part) => part.isNotEmpty && part != '—');

    for (final segment in segments) {
      final isBullet = segment.startsWith('• ');
      final isLabel = RegExp(r'^[A-Z][A-Za-z &/,()-]{1,48}:').hasMatch(segment);
      if (isBullet || isLabel) {
        flushParagraph();
        output.add(segment);
      } else {
        if (paragraph.isNotEmpty &&
            RegExp(r'^[A-Z][A-Za-z &/,()-]{1,48}:').hasMatch(segment)) {
          flushParagraph();
        }
        paragraph.add(segment);
      }
    }
  }

  flushParagraph();
  return output.join('\n');
}

String _cleanLine(String line) {
  return line
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'^[\s|#]+|[\s|#]+$'), '')
      .trim();
}

String _limitText(String value, int maxCharacters) {
  if (value.length <= maxCharacters) return value;
  final boundary = value.lastIndexOf(' ', maxCharacters);
  return '${value.substring(0, boundary > 0 ? boundary : maxCharacters).trimRight()}…';
}

_DepartmentLeader? _parseLeader(String source) {
  final block = _extractSection(
    source,
    startPattern: r'^\s*Message\s+From\s+HOD\s*$',
    endPattern: r'^\s*(?:Vision|Mission)\s*$',
  );
  if (block.isEmpty) return null;
  final lines = block
      .split('\n')
      .map(_cleanLine)
      .where((e) => e.isNotEmpty)
      .toList();
  if (lines.isEmpty) return null;
  final name = lines.firstWhere(
    (line) => RegExp(
      r'^(?:Dr\.?|Mr\.?|Mrs\.?|Ms\.?|Prof\.?)\s',
      caseSensitive: false,
    ).hasMatch(line),
    orElse: () => lines.first,
  );
  final designation = lines.firstWhere(
    (line) =>
        line != name &&
        RegExp(
          r'Professor|Head|Lecturer|Coordinator',
          caseSensitive: false,
        ).hasMatch(line),
    orElse: () => '',
  );
  final email =
      RegExp(
        r'[A-Z0-9._%+-]+@jssateb\.ac\.in',
        caseSensitive: false,
      ).firstMatch(block)?.group(0) ??
      '';
  return _DepartmentLeader(name: name, designation: designation, email: email);
}

List<_FacultyProfile> _parseFacultyProfiles(String source, String slug) {
  final matches = RegExp(
    r'^\s*(?:JSS Academy of Technical Education,? Bengaluru\s*)?FACULTY\s+PROFILE\b[^\n]*',
    caseSensitive: false,
    multiLine: true,
  ).allMatches(source).toList();
  final profiles = <_FacultyProfile>[];
  var profileIndex = 0;

  for (var i = 0; i < matches.length; i++) {
    final match = matches[i];
    final heading = match.group(0) ?? '';
    if (RegExp(
      r'Extended\s+Faculty\s+Profile',
      caseSensitive: false,
    ).hasMatch(heading)) {
      continue;
    }
    final previousLineStart = source.lastIndexOf('\n', match.start - 1) + 1;
    final previousLine = source
        .substring(previousLineStart, match.start)
        .trim();
    if (RegExp(r'Extended\s*$', caseSensitive: false).hasMatch(previousLine)) {
      continue;
    }
    final nextStart = i + 1 < matches.length
        ? matches[i + 1].start
        : source.length;
    final block = source.substring(match.start, nextStart);
    final name =
        _field(block, r'NAME') ?? _nameFromProfileHeading(heading, block);
    if (name.isEmpty || _isFooterName(name)) continue;
    profileIndex++;

    final designation =
        _field(block, r'DESIGNATION') ?? _designationFromText(block);
    final email =
        RegExp(
          r'[A-Z0-9._%+-]+@(?:jssateb\.ac\.in|gmail\.com|outlook\.com)',
          caseSensitive: false,
        ).firstMatch(block)?.group(0) ??
        '';
    final phone = _field(block, r'(?:PHONE|Ph\.?\s*No\.?)') ?? '';
    final joiningDate =
        _field(block, r'(?:Date of Joining|Joining Date)(?:\s*\(JSSATEB\))?') ??
        '';
    final experience = _experience(block);
    final education = _education(block);
    final summary = _labeledParagraph(
      block,
      r'Biography|Profile Summary',
      stopLabels: r'Qualification|Teaching Experience|Area of Research|Research Details',
      limit: 380,
    );
    final research = _labeledParagraph(
      block,
      r'(?:Areas? of Research|Research Interests?|Research Area)',
      stopLabels: r'Qualification|Teaching Experience|Research Details|Publications|Awards|Subjects Taught',
      limit: 320,
    );
    final teaching = _labeledParagraph(
      block,
      r'Subjects Taught|Courses Taught',
      stopLabels: r'Ph\.?D\.? Guided|Journal Publication|Conference Publication|Research Funded Projects|Awards',
      limit: 260,
    );
    final highlights = _highlights(block);
    final educationToShow = education.isNotEmpty
        ? education
        : _educationFromQualificationLine(
            _field(block, r'Qualification') ?? '',
          );

    profiles.add(
      _FacultyProfile.fromDetails(
        name: name,
        designation: designation,
        email: email,
        phone: phone,
        joiningDate: joiningDate,
        experience: experience,
        summary: summary,
        research: research,
        teaching: teaching,
        education: educationToShow,
        highlights: highlights,
        portraitPath:
            'assets/images/faculty/$slug/faculty_${profileIndex.toString().padLeft(2, '0')}.jpg',
      ),
    );
  }
  return profiles;
}

List<_FacultyProfile> _parseFacultyDirectory(String source, String slug) {
  final start = RegExp(
    r'^\s*(?:teaching|tecahing)\s+faculty\s*\+?\s*$',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(source);
  if (start == null) return const [];
  final remaining = source.substring(start.end);
  final end = RegExp(
    r'^\s*(?:Technical Staff|Supporting Staff|FDPs?/|Professional Society|Departments\s*$)',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(remaining);
  final directory = remaining.substring(0, end?.start ?? remaining.length);
  final rows = RegExp(
    r'^\s*(\d+)\s*\|\s*\|([\s\S]*?)(?=^\s*\d+\s*\|\s*\||$(?![\s\S]))',
    multiLine: true,
    dotAll: true,
  ).allMatches(directory);
  final parsed = <_FacultyProfile>[];
  var index = 0;

  for (final row in rows) {
    final rawFields = row
        .group(0)!
        .split('|')
        .map(_cleanLine)
        .where((v) => v.isNotEmpty)
        .toList();
    if (rawFields.length < 3) {
      continue;
    }
    final name = rawFields.length > 1 ? rawFields[1] : '';
    if (name.isEmpty ||
        RegExp(r'Faculty Name|Name$', caseSensitive: false).hasMatch(name)) {
      continue;
    }
    index++;
    final email =
        RegExp(
          r'[A-Z0-9._%+-]+@(?:jssateb\.ac\.in|gmail\.com|outlook\.com)',
          caseSensitive: false,
        ).firstMatch(row.group(0)!)?.group(0) ??
        '';
    final profile = _FacultyProfile.fromDetails(
      name: name,
      designation: rawFields.length > 3 ? rawFields[3] : '',
      email: email,
      phone: '',
      joiningDate: rawFields.length > 5 ? rawFields[5] : '',
      experience: rawFields.length > 4 && rawFields[4].isNotEmpty
          ? '${rawFields[4]} years'
          : '',
      summary: '',
      research: '',
      teaching: '',
      education: rawFields.length > 2
          ? _educationFromQualificationLine(rawFields[2])
          : const [],
      highlights: const [],
      portraitPath:
          'assets/images/faculty/$slug/faculty_${index.toString().padLeft(2, '0')}.jpg',
    );
    parsed.add(profile);
  }
  return parsed;
}

List<_FacultyProfile> _mergeFaculty(
  List<_FacultyProfile> directory,
  List<_FacultyProfile> profiles,
) {
  if (directory.isEmpty) return profiles;
  if (profiles.isEmpty) return directory;
  final profileByName = <String, _FacultyProfile>{
    for (final profile in profiles) _normalizeName(profile.name): profile,
  };
  final merged = <_FacultyProfile>[];
  for (var i = 0; i < directory.length; i++) {
    final member = directory[i];
    final detail =
        profileByName[_normalizeName(member.name)] ??
        profiles.cast<_FacultyProfile?>().firstWhere(
          (profile) =>
              profile != null &&
              (_normalizeName(profile.name)
                      .contains(_normalizeName(member.name)) ||
                  _normalizeName(member.name)
                      .contains(_normalizeName(profile.name))),
          orElse: () => null,
        );
    if (detail == null) {
      merged.add(member);
      continue;
    }
    merged.add(
      _FacultyProfile.fromDetails(
        name: member.name,
        designation: member.designation.isNotEmpty
            ? member.designation
            : detail.designation,
        email: member.email.isNotEmpty ? member.email : detail.email,
        phone: detail.phone,
        joiningDate: member.joiningDate.isNotEmpty
            ? member.joiningDate
            : detail.joiningDate,
        experience: member.experience.isNotEmpty
            ? member.experience
            : detail.experience,
        summary: detail.summary,
        research: detail.research,
        teaching: detail.teaching,
        education: detail.education.isNotEmpty
            ? detail.education
            : member.education,
        highlights: detail.highlights,
        portraitPath: detail.portraitPath ?? member.portraitPath,
      ),
    );
  }
  final known = merged.map((member) => _normalizeName(member.name)).toSet();
  merged.addAll(
    profiles.where((profile) => !known.contains(_normalizeName(profile.name))),
  );
  return merged;
}

String? _field(String block, String labels) {
  final expression = RegExp(
    '(?:^|\\n)\\s*(?:$labels)\\s*(?::|\\s)\\s*([^\\n]+)',
    caseSensitive: false,
    multiLine: true,
  );
  final match = expression.firstMatch(block);
  if (match == null) return null;
  final value = _cleanLine(match.group(1) ?? '');
  return value.isEmpty ? null : value;
}

String _nameFromProfileHeading(String heading, String block) {
  final explicit = RegExp(
    r'FACULTY\s+PROFILE\s+(?:of\s+)?(.+?)(?:,\s*(?:Professor|Associate|Assistant)|$)',
    caseSensitive: false,
  ).firstMatch(heading)?.group(1);
  if (explicit != null) {
    return _cleanLine(explicit);
  }
  final lines = block
      .split('\n')
      .map(_cleanLine)
      .where((line) => line.isNotEmpty);
  for (final line in lines.take(14)) {
    if (RegExp(
      r'JSS|Mahavidyapeetha|Academy|Technical Education|Department:|Personal Details|Faculty Profile',
      caseSensitive: false,
    ).hasMatch(line)) {
      continue;
    }
    if (RegExp(
      r'^(?:Dr\.?|Mr\.?|Mrs\.?|Ms\.?|Prof\.?)\s',
      caseSensitive: false,
    ).hasMatch(line)) {
      return line;
    }
  }
  return '';
}

String _designationFromText(String block) {
  final match = RegExp(
    r'^\s*((?:Associate|Assistant|Adjunct|Visiting|Professor)(?:\s+Professor)?(?:\s*&\s*Head)?|Professor\s*&\s*Head|Head of Department)\b[^\n]*',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(block);
  return match == null ? '' : _cleanLine(match.group(1) ?? match.group(0)!);
}

String _experience(String block) {
  final total = RegExp(
    r'^\s*Total Experience in Years\s*([^\n]*(?:\n[^\n]*)?)',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(block)?.group(1);
  if (total != null && total.trim().isNotEmpty) {
    return _cleanLine(total.replaceAll(RegExp(r'\s{2,}'), ' · '));
  }
  final teaching = _field(block, r'Teaching Experience');
  return teaching ?? '';
}

List<String> _education(String block) {
  final start = RegExp(
    r'\bQualifications?\b\s*:?',
    caseSensitive: false,
  ).firstMatch(block);
  if (start == null) return const [];
  final remaining = block.substring(start.end);
  final end = RegExp(
    r'\b(?:Research\s*&\s*Publications|Research and Publications|Research Details|Area of Research|Teaching Experience|Research Guidance)\b',
    caseSensitive: false,
  ).firstMatch(remaining);
  final section = remaining.substring(0, end?.start ?? remaining.length);
  final found = <String>[];
  final degrees = RegExp(
    r'\b(?:Ph\s*\.?\s*D\s*\.?|M\s*\.?\s*Tech\s*\.?|M\s*\.?\s*E\s*\.?|MCA|MBA|M\s*\.?\s*Sc\s*\.?|B\s*\.?\s*Tech\s*\.?|B\s*\.?\s*E\s*\.?|BCA|B\s*\.?\s*Sc\s*\.?)',
    caseSensitive: false,
  );
  for (final match in degrees.allMatches(section)) {
    final degree = _normalizeDegree(match.group(0)!);
    if (!found.contains(degree)) found.add(degree);
  }
  return found.take(5).toList();
}

List<String> _educationFromQualificationLine(String value) {
  if (value.isEmpty) return const [];
  final found = <String>[];
  final degrees = RegExp(
    r'\b(?:Ph\s*\.?\s*D\s*\.?|M\s*\.?\s*Tech\s*\.?|M\s*\.?\s*E\s*\.?|MCA|MBA|M\s*\.?\s*Sc\s*\.?|B\s*\.?\s*Tech\s*\.?|B\s*\.?\s*E\s*\.?|BCA|B\s*\.?\s*Sc\s*\.?)',
    caseSensitive: false,
  );
  for (final match in degrees.allMatches(value)) {
    final degree = _normalizeDegree(match.group(0)!);
    if (!found.contains(degree)) found.add(degree);
  }
  return found.take(5).toList();
}

String _normalizeDegree(String raw) {
  final normalized = raw.toUpperCase().replaceAll(RegExp(r'\s+'), '');
  if (normalized.startsWith('P')) return 'Ph.D.';
  if (normalized.startsWith('MCA')) return 'MCA';
  if (normalized.startsWith('MBA')) return 'MBA';
  if (normalized.startsWith('BCA')) return 'BCA';
  if (normalized.startsWith('M')) {
    if (normalized.contains('TECH')) return 'M.Tech.';
    if (normalized.contains('SC')) return 'M.Sc.';
    return 'M.E.';
  }
  if (normalized.startsWith('B')) {
    if (normalized.contains('TECH')) return 'B.Tech.';
    if (normalized.contains('SC')) return 'B.Sc.';
    return 'B.E.';
  }
  return raw;
}

String _labeledParagraph(
  String block,
  String labelPattern, {
  required String stopLabels,
  required int limit,
}) {
  final start = RegExp(
    '(?:^|\\n)\\s*(?:$labelPattern)\\s*:?\\s*',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(block);
  if (start == null) return '';
  final remaining = block.substring(start.end);
  final end = RegExp(
    '(?:^|\\n)\\s*(?:$stopLabels)\\s*:?',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(remaining);
  final value = _cleanSection(
    remaining.substring(0, end?.start ?? remaining.length),
  );
  return _limitText(value, limit);
}

List<String> _highlights(String block) {
  final values = <String>[];
  final award = _labeledParagraph(
    block,
    r'Awards? Received|Awards? & Recognition',
    stopLabels:
        r'Publications|Professional Society|Research Details|Faculty Profile',
    limit: 180,
  );
  if (award.isNotEmpty &&
      !RegExp(r'^(?:NIL|NA|None)$', caseSensitive: false).hasMatch(award)) {
    values.add(award);
  }
  final metrics = RegExp(
    r'^\s*(?:Papers Published in (?:Web of Science|SCOPUS|other) indexed Journals|Ph\.?D\.? Awarded)\s*([^\n]*)',
    caseSensitive: false,
    multiLine: true,
  ).allMatches(block).take(2);
  for (final match in metrics) {
    final value = _cleanLine('${match.group(0)} ${match.group(1)}');
    if (value.isNotEmpty) values.add(_limitText(value, 110));
  }
  return values;
}

String _normalizeName(String name) {
  return name
      .toLowerCase()
      .replaceAll(RegExp(r'^(?:dr|mr|mrs|ms|prof)\.?\s*'), '')
      .replaceAll(RegExp(r'[^a-z0-9]'), '');
}

bool _isFooterName(String name) => RegExp(
  r'JSS|Mahavidyapeetha|Academy|Department|Bangalore',
  caseSensitive: false,
).hasMatch(name);
