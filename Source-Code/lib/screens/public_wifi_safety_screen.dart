import 'package:flutter/material.dart';
import '../widgets/complete_lesson_button.dart';

class PublicWifiSafetyScreen extends StatefulWidget {
  const PublicWifiSafetyScreen({super.key});

  @override
  State<PublicWifiSafetyScreen> createState() => _PublicWifiSafetyScreenState();
}

class _PublicWifiSafetyScreenState extends State<PublicWifiSafetyScreen> {
  int _selected = 0;

  static const _tabs = ['Risks', 'How Attacks Happen', 'Stay Safe'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07131F),
      body: Stack(
        children: [
          const _Bg(),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      ),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          'Public Wi-Fi Safety',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _tabs.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        final on = i == _selected;
                        final colors = [const Color(0xFFFF8A65), const Color(0xFFFFB74D), const Color(0xFF00E5A0)];
                        return GestureDetector(
                          onTap: () => setState(() => _selected = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: on ? colors[i].withOpacity(0.18) : Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: on ? colors[i].withOpacity(0.6) : Colors.white.withOpacity(0.08)),
                            ),
                            child: Text(
                              _tabs[i],
                              style: TextStyle(
                                color: on ? colors[i] : Colors.white60,
                                fontSize: 13,
                                fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _hero(),
                        const SizedBox(height: 20),
                        const SizedBox(height: 10),
                        const CompleteLessonButton(lessonId: 'Public Wi-Fi Safety'),
                        ..._contentFor(_selected),
                        const SizedBox(height: 20),
                        _bottomCard(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF3D2230), Color(0xFF102A40)]),
        border: Border.all(color: const Color(0xFFFF8A65).withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: const Color(0xFFFF8A65).withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.wifi_tethering_error_rounded, color: Color(0xFFFF8A65), size: 28),
          ),
          const SizedBox(height: 14),
          const Text('Free Wi-Fi Can\nCost Your Privacy', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
          const SizedBox(height: 10),
          Text(
            'Open networks in cafés, airports, and hotels are convenient — but they are often unencrypted and shared with strangers, including potential attackers.',
            style: TextStyle(color: Colors.white.withOpacity(0.76), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  List<Widget> _contentFor(int tab) {
    switch (tab) {
      case 0:
        return const [
          _SectionTitle(icon: Icons.warning_amber_rounded, title: 'Main public Wi-Fi risks', color: Color(0xFFFF8A65)),
          SizedBox(height: 10),
          _RiskTile(icon: Icons.visibility_rounded, color: Color(0xFFFF8A65), title: 'Eavesdropping / snooping', detail: 'On unencrypted networks, others nearby can capture data you send, such as logins, messages, or card details.'),
          SizedBox(height: 10),
          _RiskTile(icon: Icons.wifi_off_rounded, color: Color(0xFFFFB74D), title: 'Fake hotspots (Evil Twin)', detail: 'An attacker sets up a lookalike network like "Cafe_Free_WiFi" to trick you into connecting through them.'),
          SizedBox(height: 10),
          _RiskTile(icon: Icons.swap_horiz_rounded, color: Color(0xFFCE93D8), title: 'Man-in-the-middle attacks', detail: 'Attackers secretly relay or alter your connection, even redirecting you to fake login pages.'),
          SizedBox(height: 10),
          _RiskTile(icon: Icons.gpp_bad_rounded, color: Color(0xFF64B5F6), title: 'Malware & pop-ups', detail: 'Fake update prompts or injected ads can push harmful apps or files onto your device.'),
          SizedBox(height: 10),
          _RiskTile(icon: Icons.folder_shared_outlined, color: Color(0xFF00B8D4), title: 'File & device exposure', detail: 'With sharing enabled, others on the same network may browse shared folders or devices.'),
        ];
      case 1:
        return const [
          _SectionTitle(icon: Icons.build_circle_outlined, title: 'How attacks happen', color: Color(0xFFFFB74D)),
          SizedBox(height: 10),
          _TextCard(text: 'Most public Wi-Fi attacks don\'t need advanced hacking. They rely on networks that lack encryption or on users connecting without verifying the network.'),
          SizedBox(height: 12),
          _InfoTile(icon: Icons.wifi_tethering_rounded, color: Color(0xFFFF8A65), title: 'Unencrypted traffic (HTTP)', detail: 'Without HTTPS, data travels in plain text and can be read by anyone capturing the network traffic.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.wifi_tethering_error_rounded, color: Color(0xFFFFB74D), title: 'Rogue / lookalike hotspots', detail: 'A fake access point with a trusted name auto-connects or lures you in, giving the attacker control of your traffic.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.dns_rounded, color: Color(0xFFCE93D8), title: 'DNS spoofing & fake pages', detail: 'Attackers redirect real-looking domains to fake sites to steal passwords and payment info.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.cast_connected_rounded, color: Color(0xFF64B5F6), title: 'Device file sharing', detail: 'Open network profiles may allow file or printer sharing with other connected devices.'),
        ];
      default:
        return const [
          _SectionTitle(icon: Icons.shield_rounded, title: 'How to browse safely', color: Color(0xFF00E5A0)),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.vpn_key_rounded, color: Color(0xFF00E5A0), title: 'Use a trusted VPN', detail: 'A VPN encrypts all your traffic so others on the network can\'t read or tamper with it. Use a reputable paid provider.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.https_rounded, color: Color(0xFF64B5F6), title: 'Stick to HTTPS sites', detail: 'Check for the padlock and "https". Avoid logging into sensitive accounts or making payments if a site isn\'t secure.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.toggle_off_rounded, color: Color(0xFFFFB74D), title: 'Turn off auto-join & sharing', detail: 'Disable "connect automatically" to open Wi-Fi and switch off file/sharing on public networks.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.wifi_find_rounded, color: Color(0xFF00B8D4), title: 'Verify the real network', detail: 'Ask staff for the exact network name and password. Watch out for lookalike "Free Wi-Fi" hotspots.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.signal_cellular_alt_rounded, color: Color(0xFFCE93D8), title: 'Use mobile data for sensitive tasks', detail: 'For banking, shopping, or logins, your cellular connection is usually safer than open Wi-Fi.'),
          SizedBox(height: 10),
          _InfoTile(icon: Icons.system_update_rounded, color: Color(0xFF00E5A0), title: 'Keep OS & firewall on', detail: 'Updates patch security flaws; keep your device firewall enabled and ignore suspicious pop-ups.'),
        ];
    }
  }

  Widget _bottomCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(colors: [const Color(0xFF00E5A0).withOpacity(0.14), const Color(0xFF00B8D4).withOpacity(0.08)]),
        border: Border.all(color: const Color(0xFF00E5A0).withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF7FFFD4), size: 20),
              SizedBox(width: 10),
              Text('Rule of thumb', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'If you wouldn\'t say your password out loud in a crowded café, don\'t send it over open Wi-Fi without a VPN. When in doubt, switch to mobile data or wait.',
            style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13, height: 1.6),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  const _SectionTitle({required this.icon, required this.title, required this.color});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 36, height: 36, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 20)),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700))),
      ],
    );
  }
}

class _RiskTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _RiskTile({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 21)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;
  const _InfoTile({required this.icon, required this.color, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 21)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(detail, style: TextStyle(color: Colors.white.withOpacity(0.64), fontSize: 13, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TextCard extends StatelessWidget {
  final String text;
  const _TextCard({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0F2230), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: Text(text, style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 13.5, height: 1.65)),
    );
  }
}

class _Bg extends StatelessWidget {
  const _Bg();
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF091B2A), Color(0xFF07131F), Color(0xFF081712)]))),
        Positioned(top: -40, right: -40, child: Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFFFF8A65).withOpacity(0.13), Colors.transparent])))),
      ],
    );
  }
}



