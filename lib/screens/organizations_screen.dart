import 'package:flutter/material.dart';
import '../models/campus_post.dart';
import '../services/portal_repository.dart';
import '../widgets/org_logo_avatar.dart';
import '../widgets/portal_background.dart';
import 'org_details_screen.dart';

class OrgOfficerMember {
  final String name;
  final String position;
  final String year;

  const OrgOfficerMember({
    required this.name,
    required this.position,
    this.year = '',
  });

  factory OrgOfficerMember.fromMap(Map<String, dynamic> map) =>
      OrgOfficerMember(
        name: map['name']?.toString() ?? '',
        position: map['position']?.toString() ?? 'Officer',
        year: map['year']?.toString() ?? '',
      );

  Map<String, String> toMap() => {
    'name': name,
    'position': position,
    'year': year,
  };
}

class CicsOrgProfile {
  final String code;
  final String fullName;
  final String focus;
  String motto;
  String about;
  String adviser;
  String officeLocation;
  List<OrgOfficerMember> officers;

  CicsOrgProfile({
    required this.code,
    required this.fullName,
    required this.focus,
    required this.motto,
    required this.about,
    required this.adviser,
    required this.officeLocation,
    this.officers = const [],
  });

  factory CicsOrgProfile.fromMap(
      Map<String, dynamic> map, {
        CicsOrgProfile? fallback,
      }) {
    final code = map['org_code']?.toString() ?? fallback?.code ?? '';
    final rawOfficers = map['officers'];
    final parsedOfficers = rawOfficers is List
        ? rawOfficers
        .whereType()
        .map((e) => OrgOfficerMember.fromMap(Map<String, dynamic>.from(e)))
        .toList()
        : (fallback?.officers ?? const <OrgOfficerMember>[]);

    return CicsOrgProfile(
      code: code,
      fullName: map['full_name']?.toString() ?? fallback?.fullName ?? code,
      focus: map['focus']?.toString() ??
          fallback?.focus ??
          'CICS Student Organization',
      motto: map['motto']?.toString() ??
          fallback?.motto ??
          'Excellence in Computing and Service',
      about: map['about']?.toString() ??
          fallback?.about ??
          'Accredited student organization at BatStateU Alangilan.',
      adviser: map['adviser']?.toString() ??
          fallback?.adviser ??
          'CICS Faculty Adviser',
      officeLocation: map['office_location']?.toString() ??
          fallback?.officeLocation ??
          'CICS Building, Alangilan Campus',
      officers: parsedOfficers,
    );
  }

  String get officialEmail {
    final slug = code.toLowerCase().replaceAll(' ', '');
    return '$slug.alangilan@g.batstate-u.edu.ph';
  }
}

final cicsOrgProfiles = <String, CicsOrgProfile>{
  'JPCS': CicsOrgProfile(
    code: 'JPCS',
    fullName: 'Junior Philippine Computer Society',
    focus: 'Computing & Tech Innovation',
    motto: 'Connecting Future IT Leaders Across the Nation',
    about:
    'The official student chapter of the Junior Philippine Computer Society at BatStateU Alangilan, empowering CICS students through hackathons, coding bootcamps, and industry tech talks.',
    adviser: 'Engr. Mark Anthony Reyes, MIT',
    officeLocation: 'CICS Building, 2nd Floor • Org Room A',
  ),
  'ACCESS': CicsOrgProfile(
    code: 'ACCESS',
    fullName: 'Association of Committed Computer Science Students',
    focus: 'Computer Science & Algorithms',
    motto: 'Innovating Through Logic, Research, and Code',
    about:
    'The premier academic organization for Bachelor of Science in Computer Science students, spearheading algorithmic workshops, research colloquiums, and software engineering sprints.',
    adviser: 'Prof. Clarissa Mae Mendoza, MSCS',
    officeLocation: 'CICS Building, 2nd Floor • Org Room B',
  ),
  'INTESS': CicsOrgProfile(
    code: 'INTESS',
    fullName: 'Integrated Information Technology Student Society',
    focus: 'Information Technology & Systems',
    motto: 'Bridging Systems, Enterprise, and Digital Solutions',
    about:
    'The official program organization for BS Information Technology students at BatStateU Alangilan, focused on web/mobile development, networking labs, and IT industry readiness.',
    adviser: 'Prof. Jerome Patrick Villanueva, MIT',
    officeLocation: 'CICS Building, 3rd Floor • IT Hub',
  ),
  'CICS SC': CicsOrgProfile(
    code: 'CICS SC',
    fullName: 'CICS Alangilan - Student Council',
    focus: 'Student Governance & Welfare',
    motto: 'Service, Integrity, and Excellence for Every CICS Student',
    about:
    'The highest student governing body of the College of Informatics and Computing Sciences at BatStateU Alangilan, championing student welfare, college-wide assemblies, and institutional representation.',
    adviser: 'Dr. Elena Santos-Bautista',
    officeLocation: 'CICS Building, Ground Floor • Student Council Office',
  ),
};

class OrganizationsScreen extends StatefulWidget {
  final ValueChanged<String> onSelectOrg;

  const OrganizationsScreen({super.key, required this.onSelectOrg});

  @override
  State<OrganizationsScreen> createState() => _OrganizationsScreenState();
}

class _OrganizationsScreenState extends State<OrganizationsScreen> {
  // Filters out INTESS for BSCS and ACCESS for BSIT
  List<String> get _orgOrder => cicsOrgProfiles.keys
      .where((code) => PortalRepository.instance.canViewOrgByProgram(code))
      .toList();

  Map<String, String> _membershipStatuses = {};
  final Set<String> _submittingOrgs = {};

  @override
  void initState() {
    super.initState();
    _loadMembershipStatuses();
  }

  Future<void> _loadMembershipStatuses() async {
    final repo = PortalRepository.instance;
    if (!repo.isLoggedIn || repo.currentUser.role == 'officer') return;
    try {
      final statuses = await repo.fetchMyMembershipStatuses();
      if (!mounted) return;
      setState(() => _membershipStatuses = statuses);
    } catch (_) {
      // Keep UI responsive even if offline
    }
  }

  Future<void> _handleJoinOrg(String orgCode) async {
    setState(() => _submittingOrgs.add(orgCode));
    try {
      final repo = PortalRepository.instance;
      await repo.requestOrgMembership(orgCode);
      await _loadMembershipStatuses();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Membership request sent to $orgCode.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not send request: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _submittingOrgs.remove(orgCode));
      }
    }
  }

  Widget _buildJoinActionButton(String orgCode) {
    const navy = Color(0xFF0F2547);

    if (!PortalRepository.instance.canViewOrgByProgram(orgCode)) {
      final restrictionLabel = orgCode == 'INTESS' ? 'BSIT Only' : 'BSCS Only';
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_outline_rounded,
                size: 13, color: Color(0xFF64748B)),
            const SizedBox(width: 4),
            Text(
              restrictionLabel,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
      );
    }

    final status = _membershipStatuses[orgCode];
    final isSubmitting = _submittingOrgs.contains(orgCode);

    if (status == 'approved') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFDCFCE7),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_rounded,
                size: 14, color: Color(0xFF15803D)),
            SizedBox(width: 4),
            Text(
              'Member',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF15803D),
              ),
            ),
          ],
        ),
      );
    }

    if (status == 'pending') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF3C7),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hourglass_top_rounded,
                size: 14, color: Color(0xFFB45309)),
            SizedBox(width: 4),
            Text(
              'Pending',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFFB45309),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 30,
      child: FilledButton.icon(
        onPressed: isSubmitting ? null : () => _handleJoinOrg(orgCode),
        style: FilledButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        icon: isSubmitting
            ? const SizedBox(
          width: 12,
          height: 12,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        )
            : const Icon(Icons.group_add_rounded, size: 14),
        label: Text(status == 'rejected' ? 'Re-apply' : 'Join'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0F2547);
    const gold = Color(0xFFD4AF37);
    const slateSub = Color(0xFF64748B);

    final repo = PortalRepository.instance;
    final currentUser = repo.currentUser;
    final isOfficerAccount = currentUser.role == 'officer';

    return Scaffold(
      body: PortalBackground(
        child: ListenableBuilder(
          listenable: repo,
          builder: (context, _) {
            return StreamBuilder<OrgProfileMap>(
              stream: repo.watchOrgProfiles(),
              builder: (context, orgSnapshot) {
                final remoteOrgs = orgSnapshot.data ?? const {};

                return StreamBuilder<List<CampusPost>>(
                  stream: repo.watchPosts(),
                  builder: (context, postSnapshot) {
                    final allPosts = postSnapshot.data ?? const <CampusPost>[];
                    final activePosts = allPosts
                        .where((p) => p.isPublished && !p.isArchived)
                        .toList();

                    return ListView(
                      padding: const EdgeInsets.only(bottom: 100),
                      children: [
                        PortalHeroHeader(
                          bottomPadding: 30,
                          child: Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.10),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: gold.withValues(alpha: 0.45)),
                                  ),
                                  child: const Text(
                                    'BATSTATEU ALANGILAN • CICS',
                                    style: TextStyle(
                                      color: gold,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.9,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  'Student Organizations',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Explore accredited CICS student organizations and council hubs.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 13, color: Color(0xFFCBD5E1)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        PortalResponsiveGrid(
                          spacing: 16,
                          children: _orgOrder.map((code) {
                            final fallback = cicsOrgProfiles[code]!;
                            final org = remoteOrgs.containsKey(code)
                                ? CicsOrgProfile.fromMap(
                              remoteOrgs[code]!,
                              fallback: fallback,
                            )
                                : fallback;

                            final isOwnOrg = repo.isOfficerOfOrg(org.code);
                            final postCount = activePosts
                                .where((p) => p.orgCode == org.code)
                                .length;

                            return InkWell(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => OrgDetailsScreen(
                                      orgCode: org.code,
                                      onViewFeed: () =>
                                          widget.onSelectOrg(org.code),
                                    ),
                                  ),
                                );
                                await _loadMembershipStatuses();
                              },
                              borderRadius: BorderRadius.circular(24),
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: isOwnOrg
                                        ? gold.withValues(alpha: 0.75)
                                        : Colors.transparent,
                                    width: 1.6,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: navy.withValues(alpha: 0.08),
                                      blurRadius: 20,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            OrgLogoAvatar(
                                                orgCode: org.code, size: 50),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text(
                                                        org.code,
                                                        style: const TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                          FontWeight.w900,
                                                          color: navy,
                                                        ),
                                                      ),
                                                      if (isOwnOrg) ...[
                                                        const SizedBox(width: 8),
                                                        Container(
                                                          padding: const EdgeInsets
                                                              .symmetric(
                                                              horizontal: 8,
                                                              vertical: 2.5),
                                                          decoration: BoxDecoration(
                                                            color: navy,
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                          ),
                                                          child: const Text(
                                                            'Your Org',
                                                            style: TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                              FontWeight.w800,
                                                              color: gold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ],
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    org.focus,
                                                    style: const TextStyle(
                                                      fontSize: 11.5,
                                                      fontWeight: FontWeight.w700,
                                                      color: slateSub,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          org.fullName,
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w800,
                                            color: navy,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '"${org.motto}"',
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontStyle: FontStyle.italic,
                                            color: slateSub,
                                            height: 1.35,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 16),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF1F5F9),
                                              borderRadius:
                                              BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              postSnapshot.connectionState ==
                                                  ConnectionState.waiting &&
                                                  !postSnapshot.hasData
                                                  ? 'Loading posts...'
                                                  : '$postCount active ${postCount == 1 ? 'post' : 'posts'}',
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w800,
                                                color: navy,
                                              ),
                                            ),
                                          ),
                                          if (!isOfficerAccount && repo.isLoggedIn)
                                            _buildJoinActionButton(org.code)
                                          else
                                            Row(
                                              children: [
                                                Text(
                                                  isOwnOrg
                                                      ? 'Manage & View'
                                                      : 'View Org',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w800,
                                                    color: navy,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                const Icon(
                                                    Icons.arrow_forward_rounded,
                                                    size: 16,
                                                    color: navy),
                                              ],
                                            ),
                                        ],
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
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}