import 'package:flutter/material.dart';
import 'cybercrime_awareness_screen.dart';
import 'admin_dashboard_screen.dart';
import 'digital_footprint_screen.dart';
import 'email_security_screen.dart';
import 'faq_screen.dart';
import 'privacy_policy_screen.dart';
import 'scam_detection_tools_screen.dart';
import 'smartphone_security_screen.dart';
import '../state/progress_store.dart';
import '../state/admin_store.dart';
import 'encryption_explainer_screen.dart';
import 'permissions_guide_screen.dart';
import 'public_wifi_safety_screen.dart';
import 'safe_browsing_screen.dart';
import 'daily_tips_screen.dart';
import 'privacy_quiz_screen.dart';
import 'education_screen.dart';
import 'password_safety_screen.dart';
import 'personal_info_protection_screen.dart';
import 'phishing_awareness_screen.dart';
import 'social_media_privacy_screen.dart';
import 'two_factor_guide_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07131F),
      body: Stack(
        children: [
          const _DashboardBackground(),
          SafeArea(
            child: IndexedStack(
              index: _navIndex,
              children: const [
                _HomeTab(),
                _ModulesTab(),
                _QuizTab(),
                _ProgressTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0B1C28),
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.06))),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            labelTextStyle: MaterialStateProperty.resolveWith((states) {
              final selected = states.contains(MaterialState.selected);
              return TextStyle(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? const Color(0xFF00E5A0) : Colors.white60,
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: _navIndex,
            onDestinationSelected: (i) => setState(() => _navIndex = i),
            backgroundColor: Colors.transparent,
            indicatorColor: const Color(0xFF00E5A0).withOpacity(0.18),
            elevation: 0,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined, color: Colors.white70),
                selectedIcon: Icon(Icons.home_rounded, color: Color(0xFF00E5A0)),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined, color: Colors.white70),
                selectedIcon: Icon(Icons.menu_book_rounded, color: Color(0xFF00E5A0)),
                label: 'Learn',
              ),
              NavigationDestination(
                icon: Icon(Icons.quiz_outlined, color: Colors.white70),
                selectedIcon: Icon(Icons.quiz_rounded, color: Color(0xFF00E5A0)),
                label: 'Quiz',
              ),
              NavigationDestination(
                icon: Icon(Icons.insights_outlined, color: Colors.white70),
                selectedIcon: Icon(Icons.insights_rounded, color: Color(0xFF00E5A0)),
                label: 'Progress',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardBackground extends StatelessWidget {
  const _DashboardBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)],
            ),
          ),
        ),
        Positioned(
          top: -80,
          right: -60,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [const Color(0xFF00E5A0).withOpacity(0.16), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          top: 300,
          left: -80,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [const Color(0xFF00B8D4).withOpacity(0.10), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(),
          const SizedBox(height: 22),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DailyTipsScreen()));
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: [const Color(0xFF00E5A0).withOpacity(0.16), const Color(0xFF00B8D4).withOpacity(0.08)],
                ),
                border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.28)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00E5A0).withOpacity(0.16),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(Icons.tips_and_updates_rounded, color: Color(0xFF00E5A0), size: 23),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Daily Privacy Tip', style: TextStyle(color: Color(0xFF7FFFD4), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
                        SizedBox(height: 4),
                        Text('Turn on two-factor authentication for your accounts.', style: TextStyle(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.w600, height: 1.4)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: Color(0xFF7FFFD4)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const _PrivacyScoreCard(),
          const SizedBox(height: 22),
          const _SectionTitle(title: 'Protection Status', action: 'View all'),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _StatusCard(icon: Icons.shield_rounded, title: 'Device Shield', value: 'Active', color: Color(0xFF00E5A0))),
              SizedBox(width: 12),
              Expanded(child: _StatusCard(icon: Icons.wifi_lock_rounded, title: 'Network', value: 'Secure', color: Color(0xFF00B8D4))),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _StatusCard(icon: Icons.lock_person_rounded, title: 'Data Privacy', value: 'Strong', color: Color(0xFF7FFFD4))),
              SizedBox(width: 12),
              Expanded(child: _StatusCard(icon: Icons.gpp_bad_rounded, title: 'Threats', value: '0 found', color: Color(0xFFFFB74D))),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Security Awareness',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EducationScreen()));
                },
                child: const Text(
                  'Learn more',
                  style: TextStyle(color: Color(0xFF7FFFD4), fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EducationScreen()));
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: [const Color(0xFF00E5A0).withOpacity(0.16), const Color(0xFF00B8D4).withOpacity(0.08)],
                ),
                border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00E5A0).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.school_rounded, color: Color(0xFF00E5A0), size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Privacy & Security Basics', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(
                          'Learn how to protect personal info and stay safe online.',
                          style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF7FFFD4), size: 16),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PhishingAwarenessScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.phishing_outlined,
              title: 'Phishing Alert',
              description: 'Learn how to spot fake emails and suspicious links before they steal your data.',
              tag: 'Essential',
              tagColor: Color(0xFFFF8A65),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PasswordSafetyScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.password_rounded,
              title: 'Password Hygiene',
              description: 'Use strong, unique passwords and a manager to protect every account.',
              tag: 'Recommended',
              tagColor: Color(0xFF64B5F6),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PersonalInfoProtectionScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.person_shield_outlined,
              title: 'Personal Info Protection',
              description: 'Learn how to protect your name, phone number, address, photos, and documents online.',
              tag: 'New',
              tagColor: Color(0xFF00E5A0),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TwoFactorGuideScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.phonelink_lock_rounded,
              title: 'Two-Factor Authentication',
              description: 'See how 2FA adds a second lock to your accounts and why it matters.',
              tag: 'Guide',
              tagColor: Color(0xFF7FFFD4),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SocialMediaPrivacyScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.groups_rounded,
              title: 'Social Media Privacy Guides',
              description: 'Step-by-step privacy checklists for Instagram, WhatsApp, Facebook, and more.',
              tag: 'Guides',
              tagColor: Color(0xFFCE93D8),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CybercrimeAwarenessScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.dangerous_outlined,
              title: 'Cybercrime & Online Threats',
              description: 'Understand common cybercrimes and the methods to prevent them.',
              tag: 'Guide',
              tagColor: Color(0xFFFF8A65),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EncryptionExplainerScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.enhanced_encryption_rounded,
              title: 'How Encryption Protects You',
              description: 'See how encryption keeps personal and confidential data unreadable to others.',
              tag: 'Guide',
              tagColor: Color(0xFF00B8D4),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SafeBrowsingScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.travel_explore_rounded,
              title: 'Cookies & Safe Browsing',
              description: 'Understand cookies, browser history, tracking, and how to browse safely.',
              tag: 'Guide',
              tagColor: Color(0xFFFFB74D),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PermissionsGuideScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.admin_panel_settings_rounded,
              title: 'Manage App Permissions',
              description: 'Control camera, microphone, location, contacts, and storage access.',
              tag: 'Guide',
              tagColor: Color(0xFF00E5A0),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PublicWifiSafetyScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.wifi_tethering_error_rounded,
              title: 'Public Wi-Fi Safety',
              description: 'Understand public network risks and how to browse safely on them.',
              tag: 'Guide',
              tagColor: Color(0xFFFF8A65),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EmailSecurityScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.mail_lock_rounded,
              title: 'Email & Account Security',
              description: 'Protect email, spot suspicious attachments, and secure your accounts.',
              tag: 'Guide',
              tagColor: Color(0xFF00E5A0),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SmartphoneSecurityScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.smartphone_rounded,
              title: 'Smartphone Protection',
              description: 'Screen locks, software updates, and app security for your phone.',
              tag: 'Guide',
              tagColor: Color(0xFF64B5F6),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DigitalFootprintScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.footprints_rounded,
              title: 'Digital Footprint',
              description: 'See how online activity creates traces and how to manage them.',
              tag: 'Guide',
              tagColor: Color(0xFFCE93D8),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ScamDetectionToolsScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.track_changes_rounded,
              title: 'Scam Detection Tools',
              description: 'Learn fraud indicators and practice spotting suspicious messages.',
              tag: 'Tool',
              tagColor: Color(0xFFFF8A65),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FaqScreen()));
            },
            child: const _AwarenessCard(
              icon: Icons.help_outline_rounded,
              title: 'FAQ & Support',
              description: 'Privacy guidance, cybersecurity answers, and where to get help.',
              tag: 'Help',
              tagColor: Color(0xFF7C9CFF),
            ),
          ),
          const SizedBox(height: 24),
          const _SectionTitle(title: 'Continue Learning', action: 'See all'),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PasswordSafetyScreen()));
            },
            child: const _ModuleProgressTile(
              icon: Icons.password_rounded,
              title: 'Password Safety',
              subtitle: 'Interactive learning tool',
              progress: 0.4,
              color: Color(0xFF64B5F6),
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PersonalInfoProtectionScreen()));
            },
            child: const _ModuleProgressTile(
              icon: Icons.badge_outlined,
              title: 'Personal Info Protection',
              subtitle: 'Name, phone, address, photos, docs',
              progress: 0.2,
              color: Color(0xFF00E5A0),
            ),
          ),
          const SizedBox(height: 10),
          const _ModuleProgressTile(
            icon: Icons.fingerprint_rounded,
            title: 'Digital Footprint',
            subtitle: 'Module 2 of 5',
            progress: 0.6,
            color: Color(0xFF00E5A0),
          ),
          const SizedBox(height: 10),
          const _ModuleProgressTile(
            icon: Icons.security_rounded,
            title: 'Safe Browsing Habits',
            subtitle: 'Module 3 of 5',
            progress: 0.25,
            color: Color(0xFF00B8D4),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF00E5A0), Color(0xFF00B8D4)],
            ),
            boxShadow: [
              BoxShadow(color: const Color(0xFF00E5A0).withOpacity(0.3), blurRadius: 12),
            ],
          ),
          child: const Icon(Icons.person_rounded, color: Color(0xFF062A1E)),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back',
                style: TextStyle(color: Colors.white60, fontSize: 13),
              ),
              SizedBox(height: 2),
              Text(
                'Privacy Guardian',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const _NotificationButton(),
      ],
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton();

  @override
  Widget build(BuildContext context) {
    final store = AdminScope.of(context);
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final count = store.activeNotifications.length;
        return GestureDetector(
          onTap: () => _showNotifications(context, store),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.notifications_none_rounded, color: Colors.white70),
                if (count > 0)
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: const BoxDecoration(color: Color(0xFF00E5A0), shape: BoxShape.circle),
                      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                      child: Text('$count', textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF062A1E), fontSize: 10, fontWeight: FontWeight.w800)),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showNotifications(BuildContext context, AdminStore store) {
    final items = store.activeNotifications;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF0F2230),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(children: [Icon(Icons.notifications_active_rounded, color: Color(0xFF00E5A0)), SizedBox(width: 10), Text('App Notifications', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700))]),
            const SizedBox(height: 6),
            Text('${items.length} active', style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
            const SizedBox(height: 14),
            if (items.isEmpty)
              const Text('No active notifications right now. Create one in the Admin Dashboard.', style: TextStyle(color: Colors.white60, fontSize: 13.5, height: 1.6))
            else
              ...items.map((n) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFCE93D8).withOpacity(0.25))),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(n.title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 5),
                        Text(n.body, style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 12.5, height: 1.5)),
                        const SizedBox(height: 6),
                        Text(n.audience, style: const TextStyle(color: Color(0xFF7FFFD4), fontSize: 11)),
                      ]),
                    ),
                  )),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: () { Navigator.of(sheetContext).pop(); Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DailyTipsScreen())); }, child: const Text('Daily Tips')),
                ElevatedButton.icon(
                  onPressed: () { Navigator.of(sheetContext).pop(); Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminDashboardScreen())); },
                  icon: const Icon(Icons.admin_panel_settings_rounded, size: 17),
                  label: const Text('Manage'),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00E5A0), foregroundColor: const Color(0xFF062A1E)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PrivacyScoreCard extends StatelessWidget {
  const _PrivacyScoreCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F3A3A), Color(0xFF0C2433)],
        ),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00E5A0).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            height: 110,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 110,
                  height: 110,
                  child: CircularProgressIndicator(
                    value: 0.82,
                    strokeWidth: 10,
                    backgroundColor: Colors.white.withOpacity(0.08),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5A0)),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '82',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '/100',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E5A0).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'GOOD STANDING',
                    style: TextStyle(
                      color: Color(0xFF7FFFD4),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Privacy Score',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your digital habits are strong. Complete 2 more lessons to reach Excellent.',
                  style: TextStyle(color: Colors.white.withOpacity(0.68), fontSize: 13, height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String action;
  const _SectionTitle({required this.title, required this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: Color(0xFF7FFFD4),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;
  const _StatusCard({required this.icon, required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 14),
          Text(title, style: const TextStyle(color: Colors.white60, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _AwarenessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String tag;
  final Color tagColor;
  const _AwarenessCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.tag,
    required this.tagColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: tagColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: tagColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: tagColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(color: tagColor, fontSize: 10, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(color: Colors.white.withOpacity(0.62), fontSize: 13, height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ModuleProgressTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final double progress;
  final Color color;
  const _ModuleProgressTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    backgroundColor: Colors.white.withOpacity(0.08),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Icon(Icons.chevron_right_rounded, color: Colors.white.withOpacity(0.35)),
        ],
      ),
    );
  }
}

class _ModulesTab extends StatelessWidget {
  const _ModulesTab();

  @override
  Widget build(BuildContext context) {
    final modules = const [
      _ModuleData('Password Security', 'Create strong, unique passwords and use 2FA.', Icons.password_rounded, 1.0, Color(0xFF00E5A0), 'Completed'),
      _ModuleData('Digital Footprint', 'Understand what you leave behind online.', Icons.fingerprint_rounded, 0.6, Color(0xFF00B8D4), 'In progress'),
      _ModuleData('Safe Browsing', 'Spot dangerous sites and browse securely.', Icons.travel_explore_rounded, 0.25, Color(0xFF7C9CFF), 'In progress'),
      _ModuleData('Social Media Privacy', 'Control who sees your personal information.', Icons.people_outline_rounded, 0.0, Color(0xFFFFB74D), 'Not started'),
      _ModuleData('Phishing & Scams', 'Recognize and avoid common online scams.', Icons.phishing_outlined, 0.0, Color(0xFFFF8A65), 'Not started'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Learning Modules', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Build your cybersecurity skills step by step.', style: TextStyle(color: Colors.white.withOpacity(0.65), fontSize: 14)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(colors: [const Color(0xFF00B8D4).withOpacity(0.25), const Color(0xFF00E5A0).withOpacity(0.10)]),
              border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your learning path', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                      SizedBox(height: 6),
                      Text('2 of 5 modules completed', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ),
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: 0.4,
                        strokeWidth: 5,
                        backgroundColor: Colors.white.withOpacity(0.1),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5A0)),
                      ),
                      const Text('40%', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...modules.map((m) {
            Widget card = _ModuleCard(data: m);
            if (m.title == 'Password Security') {
              card = GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PasswordSafetyScreen())),
                child: card,
              );
            } else if (m.title == 'Social Media Privacy') {
              card = GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SocialMediaPrivacyScreen())),
                child: card,
              );
            } else if (m.title == 'Digital Footprint') {
              card = GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DigitalFootprintScreen())),
                child: card,
              );
            } else if (m.title == 'Phishing & Scams') {
              card = GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PhishingAwarenessScreen())),
                child: card,
              );
            }
            return Padding(padding: const EdgeInsets.only(bottom: 12), child: card);
          }),
        ],
      ),
    );
  }
}

class _ModuleData {
  final String title;
  final String description;
  final IconData icon;
  final double progress;
  final Color color;
  final String status;
  const _ModuleData(this.title, this.description, this.icon, this.progress, this.color, this.status);
}

class _ModuleCard extends StatelessWidget {
  final _ModuleData data;
  const _ModuleCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: data.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(data.icon, color: data.color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(data.title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                    ),
                    Text(
                      data.status,
                      style: TextStyle(
                        color: data.progress == 1.0 ? const Color(0xFF7FFFD4) : Colors.white54,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(data.description, style: TextStyle(color: Colors.white.withOpacity(0.62), fontSize: 13, height: 1.4)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: data.progress,
                    minHeight: 6,
                    backgroundColor: Colors.white.withOpacity(0.08),
                    valueColor: AlwaysStoppedAnimation<Color>(data.color),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizTab extends StatelessWidget {
  const _QuizTab();

  @override
  Widget build(BuildContext context) {
    final quizzes = const [
      _QuizData('Password Mastery', '10 questions', '8/10', Icons.password_rounded, Color(0xFF00E5A0), true),
      _QuizData('Phishing Detection', '8 questions', 'Start', Icons.phishing_outlined, Color(0xFFFF8A65), false),
      _QuizData('Privacy Basics', '12 questions', 'Start', Icons.privacy_tip_outlined, Color(0xFF64B5F6), false),
      _QuizData('Safe Social Media', '10 questions', 'Locked', Icons.lock_outline_rounded, Color(0xFFB0BEC5), false),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Security Quiz', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PrivacyQuizScreen()));
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF00E5A0), Color(0xFF00B8D4)],
                ),
                boxShadow: [BoxShadow(color: const Color(0xFF00E5A0).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF062A1E).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.quiz_rounded, color: Color(0xFF062A1E), size: 28),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Digital Privacy Quiz', style: TextStyle(color: Color(0xFF062A1E), fontSize: 17, fontWeight: FontWeight.w800)),
                        SizedBox(height: 4),
                        Text('10 questions • 4 choices each', style: TextStyle(color: Color(0xFF0B4A3A), fontSize: 12.5, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_rounded, color: Color(0xFF062A1E)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text('Test your knowledge and earn privacy points.', style: TextStyle(color: Colors.white.withOpacity(0.65), fontSize: 14)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF183B5A), Color(0xFF102535)],
              ),
              border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD54F).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.emoji_events_rounded, color: Color(0xFFFFD54F), size: 30),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Quiz Streak', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                      SizedBox(height: 4),
                      Text('3 days in a row. Keep it up!', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ),
                const Text('🔥 3', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Available Quizzes', action: '4 total'),
          const SizedBox(height: 12),
          ...quizzes.map((q) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _QuizCard(data: q),
              )),
        ],
      ),
    );
  }
}

class _QuizData {
  final String title;
  final String questions;
  final String action;
  final IconData icon;
  final Color color;
  final bool completed;
  const _QuizData(this.title, this.questions, this.action, this.icon, this.color, this.completed);
}

class _QuizCard extends StatelessWidget {
  final _QuizData data;
  const _QuizCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final locked = data.action == 'Locked';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: data.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(data.icon, color: data.color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(data.questions, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: data.completed
                  ? const Color(0xFF00E5A0).withOpacity(0.12)
                  : locked
                      ? Colors.white.withOpacity(0.05)
                      : data.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: data.completed
                    ? const Color(0xFF00E5A0).withOpacity(0.3)
                    : locked
                        ? Colors.white.withOpacity(0.08)
                        : data.color.withOpacity(0.3),
              ),
            ),
            child: Text(
              data.action,
              style: TextStyle(
                color: data.completed ? const Color(0xFF7FFFD4) : locked ? Colors.white38 : data.color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressTab extends StatelessWidget {
  const _ProgressTab();

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final lessons = ProgressStore.allLessons;
        final completed = store.completedLessons;
        final lessonPct = store.lessonPercent.round();
        final quizPct = store.quizAverage.round();
        final overallPct = store.overallPercent.round();
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Your Progress', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Completed lessons, quiz scores, learning percentages, and achievements.', style: TextStyle(color: Colors.white.withOpacity(0.65), fontSize: 14)),
              const SizedBox(height: 20),
              _ProgressRingCard(overallPct, completed.length, lessons.length, store.quizScores.length, store.achievements.length),
              const SizedBox(height: 24),
              const _SectionTitle(title: 'Learning Percentages', action: ''),
              const SizedBox(height: 14),
              _SkillBar(label: 'Lessons Completed', value: lessonPct / 100.0, color: const Color(0xFF00E5A0)),
              const SizedBox(height: 12),
              _SkillBar(label: 'Average Quiz Score', value: quizPct / 100.0, color: const Color(0xFF64B5F6)),
              const SizedBox(height: 12),
              _SkillBar(label: 'Overall Progress', value: overallPct / 100.0, color: const Color(0xFFCE93D8)),
              const SizedBox(height: 24),
              const _SectionTitle(title: 'Quiz Scores', action: ''),
              const SizedBox(height: 12),
              if (store.quizScores.isEmpty)
                const _EmptyCard(text: 'Take a quiz to see your scores here. Try the Privacy Quiz, Phishing Quiz, or Scam Detection practice.')
              else
                ...ProgressStore.allQuizzes.map((name) {
                  final score = store.quizScores[name];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _QuizScoreTile(name: name, score: score),
                  );
                }),
              const SizedBox(height: 20),
              const _SectionTitle(title: 'Completed Lessons', action: ''),
              const SizedBox(height: 12),
              ...lessons.map((name) {
                final done = completed.contains(name);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _LessonProgressTile(name: name, done: done),
                );
              }),
              const SizedBox(height: 20),
              const _SectionTitle(title: 'Achievements', action: ''),
              const SizedBox(height: 12),
              ..._achievements.map((a) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _AchievementTile(
                      icon: a.icon,
                      title: a.title,
                      subtitle: a.description,
                      color: store.achievements.contains(a.title) ? a.color : Colors.white24,
                      unlocked: store.achievements.contains(a.title),
                    ),
                  )),
              const SizedBox(height: 24),
              InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminDashboardScreen())),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.22))),
                  child: const Row(
                    children: [
                      Icon(Icons.admin_panel_settings_rounded, color: Color(0xFF64B5F6), size: 22),
                      SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Admin Dashboard', style: TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                        SizedBox(height: 3),
                        Text('Manage modules, quizzes, content, and notifications', style: TextStyle(color: Colors.white54, fontSize: 12)),
                      ])),
                      Icon(Icons.chevron_right_rounded, color: Colors.white38),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.22))),
                  child: const Row(
                    children: [
                      Icon(Icons.privacy_tip_outlined, color: Color(0xFF00E5A0), size: 22),
                      SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Privacy Policy', style: TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                        SizedBox(height: 3),
                        Text('See what data this app collects and how it is handled', style: TextStyle(color: Colors.white54, fontSize: 12)),
                      ])),
                      Icon(Icons.chevron_right_rounded, color: Colors.white38),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static const List<_AchievementDef> _achievements = [
    _AchievementDef('First Shield', 'Complete your first lesson', Icons.verified_user_rounded, Color(0xFF00E5A0)),
    _AchievementDef('Quick Learner', 'Complete 3 lessons', Icons.bolt_rounded, Color(0xFFFFD54F)),
    _AchievementDef('Halfway Hero', 'Complete 8 lessons', Icons.local_fire_department_rounded, Color(0xFFFF8A65)),
    _AchievementDef('Privacy Master', 'Complete all 15 lessons', Icons.military_tech_rounded, Color(0xFFCE93D8)),
    _AchievementDef('Quiz Starter', 'Finish your first quiz', Icons.quiz_rounded, Color(0xFF64B5F6)),
    _AchievementDef('Sharp Eye', 'Score 80% or higher on a quiz', Icons.visibility_rounded, Color(0xFF00B8D4)),
    _AchievementDef('Scenario Pro', 'Try all 3 quizzes', Icons.emoji_events_rounded, Color(0xFF7FFFD4)),
  ];
}

class _AchievementDef {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  const _AchievementDef(this.title, this.description, this.icon, this.color);
}

class _ProgressRingCard extends StatelessWidget {
  final int percent;
  final int doneLessons;
  final int totalLessons;
  final int quizCount;
  final int achievementCount;
  const _ProgressRingCard(this.percent, this.doneLessons, this.totalLessons, this.quizCount, this.achievementCount);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0F3A3A), Color(0xFF102A40)]),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.28)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 92,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: percent / 100.0,
                  strokeWidth: 9,
                  backgroundColor: Colors.white.withOpacity(0.08),
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00E5A0)),
                ),
                Center(child: Text('$percent%', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800))),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Overall Learning', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 5),
                Text('$doneLessons/$totalLessons lessons done', style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13)),
                Text('$quizCount quizzes taken', style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13)),
                Text('$achievementCount achievements unlocked', style: TextStyle(color: Colors.white.withOpacity(0.72), fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizScoreTile extends StatelessWidget {
  final String name;
  final int? score;
  const _QuizScoreTile({required this.name, required this.score});

  @override
  Widget build(BuildContext context) {
    final c = score == null ? Colors.white24 : score! >= 80 ? const Color(0xFF00E5A0) : const Color(0xFF64B5F6);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(14), border: Border.all(color: c.withOpacity(0.25))),
      child: Row(
        children: [
          Icon(Icons.quiz_outlined, color: c, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600))),
          Text(score == null ? 'Not taken' : '$score%', style: TextStyle(color: c, fontSize: 14, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _LessonProgressTile extends StatelessWidget {
  final String name;
  final bool done;
  const _LessonProgressTile({required this.name, required this.done});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(12), border: Border.all(color: done ? const Color(0xFF00E5A0).withOpacity(0.25) : Colors.white.withOpacity(0.05))),
      child: Row(
        children: [
          Icon(done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: done ? const Color(0xFF00E5A0) : Colors.white24, size: 19),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: TextStyle(color: done ? Colors.white : Colors.white60, fontSize: 13.5, fontWeight: done ? FontWeight.w600 : FontWeight.w400))),
          Text(done ? '100%' : '0%', style: TextStyle(color: done ? const Color(0xFF7FFFD4) : Colors.white30, fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  final String text;
  const _EmptyCard({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13, height: 1.55)),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _MetricCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyActivityCard extends StatelessWidget {
  const _WeeklyActivityCard();

  @override
  Widget build(BuildContext context) {
    final days = const ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final values = const [0.4, 0.7, 0.5, 0.9, 0.3, 0.6, 0.2];
    final active = 3;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(days.length, (i) {
          final isToday = i == active;
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 28,
                height: 120 * values[i] + 16,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: isToday
                        ? const [Color(0xFF00B8D4), Color(0xFF00E5A0)]
                        : [const Color(0xFF00E5A0).withOpacity(0.18), const Color(0xFF00E5A0).withOpacity(0.35)],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                days[i],
                style: TextStyle(
                  color: isToday ? const Color(0xFF7FFFD4) : Colors.white54,
                  fontSize: 12,
                  fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _SkillBar({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13))),
            Text('${(value * 100).round()}%', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 7,
            backgroundColor: Colors.white.withOpacity(0.08),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool unlocked;
  const _AchievementTile({required this.icon, required this.title, required this.subtitle, required this.color, this.unlocked = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2230),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: unlocked ? color.withOpacity(0.22) : Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: color.withOpacity(unlocked ? 0.14 : 0.05), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: unlocked ? Colors.white : Colors.white54, fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Icon(unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded, color: color.withOpacity(unlocked ? 0.8 : 0.5), size: 20),
        ],
      ),
    );
  }
}













































