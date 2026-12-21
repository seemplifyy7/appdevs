import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const vybeBg = Color(0xFF0B0912);
const vybeSurface = Color(0xFF191424);
const vybePurple = Color(0xFF9B6DFF);
const vybeMuted = Color(0xFFAAA3B8);

class VYBENavigation extends StatefulWidget {
  const VYBENavigation({super.key});

  @override
  State<VYBENavigation> createState() => _VYBENavigationState();
}

class _VYBENavigationState extends State<VYBENavigation> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    ActivityScreen(),
    ChallengesScreen(),
    LeaderboardScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: vybeBg,
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: vybeSurface,
          border: Border(
            top: BorderSide(color: Colors.white10),
          ),
        ),
        child: SafeArea(
          child: NavigationBar(
            backgroundColor: vybeSurface,
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() => selectedIndex = index);
            },
            indicatorColor: vybePurple.withValues(alpha: 0.18),
            height: 68,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.directions_walk_outlined),
                selectedIcon: Icon(Icons.directions_walk_rounded),
                label: 'Activity',
              ),
              NavigationDestination(
                icon: Icon(Icons.flag_outlined),
                selectedIcon: Icon(Icons.flag_rounded),
                label: 'Challenges',
              ),
              NavigationDestination(
                icon: Icon(Icons.emoji_events_outlined),
                selectedIcon: Icon(Icons.emoji_events_rounded),
                label: 'Ranks',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// REUSABLE PAGE HEADER

class VybeHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const VybeHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.bolt_rounded, color: vybePurple, size: 28),
            SizedBox(width: 7),
            Text(
              'VYBE',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
            Spacer(),
            CircleAvatar(
              radius: 19,
              backgroundColor: vybeSurface,
              child: Icon(Icons.notifications_none_rounded),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Text(
          title,
          style: const TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(color: vybeMuted, fontSize: 13),
        ),
      ],
    );
  }
}

// REUSABLE STAT CARD

class VybeStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;

  const VybeStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: vybeSurface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: vybePurple, size: 23),
          const SizedBox(height: 17),
          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            title,
            style: const TextStyle(color: vybeMuted, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            unit,
            style: const TextStyle(color: vybePurple, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VybeHeader(
              title: 'Good evening 👋',
              subtitle: 'Every step counts. Make today yours.',
            ),
            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF352052), Color(0xFF191424)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('YOUR CURRENT LEVEL',
                      style: TextStyle(color: vybeMuted, fontSize: 11,
                          letterSpacing: 1.5)),
                  SizedBox(height: 9),
                  Text('LEVEL 01',
                      style: TextStyle(fontSize: 27,
                          fontWeight: FontWeight.w900)),
                  SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: 0.25,
                    minHeight: 7,
                    backgroundColor: Colors.white12,
                    valueColor: AlwaysStoppedAnimation(vybePurple),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  SizedBox(height: 8),
                  Text('250 / 1,000 XP to Level 2',
                      style: TextStyle(color: vybeMuted, fontSize: 11)),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text('TODAY\'S ACTIVITY',
                style: TextStyle(fontWeight: FontWeight.bold,
                    letterSpacing: 1)),
            const SizedBox(height: 13),

            const Row(
              children: [
                Expanded(
                  child: VybeStatCard(
                    title: 'Steps',
                    value: '0',
                    unit: 'Daily goal: 10,000',
                    icon: Icons.directions_walk_rounded,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: VybeStatCard(
                    title: 'Distance',
                    value: '0.0',
                    unit: 'Kilometres',
                    icon: Icons.route_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: VybeStatCard(
                    title: 'Tokens',
                    value: '0',
                    unit: 'VYBE balance',
                    icon: Icons.monetization_on_outlined,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: VybeStatCard(
                    title: 'Streak',
                    value: '0',
                    unit: 'Days in a row',
                    icon: Icons.local_fire_department_rounded,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),
            const Text('DAILY OBJECTIVE',
                style: TextStyle(fontWeight: FontWeight.bold,
                    letterSpacing: 1)),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: vybeSurface,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: Colors.white10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.flag_rounded,
                      color: vybePurple, size: 30),
                  SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Take your first 10,000 steps',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 5),
                        Text('Reward: 30 VYBE Tokens',
                            style: TextStyle(color: vybeMuted,
                                fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded,
                      color: vybeMuted, size: 15),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ACTIVITY SCREEN

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VybeHeader(
              title: 'Your Activity',
              subtitle: 'Track every move and every kilometre.',
            ),
            const SizedBox(height: 25),
            const VybeStatCard(
              title: 'Total steps today',
              value: '0',
              unit: 'Steps',
              icon: Icons.directions_walk_rounded,
            ),
            const SizedBox(height: 20),
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                color: vybeSurface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white10),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map_outlined,
                      color: vybePurple, size: 48),
                  SizedBox(height: 12),
                  Text('Your GPS map will appear here'),
                  SizedBox(height: 6),
                  Text('Route tracking coming next',
                      style: TextStyle(color: vybeMuted,
                          fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('ACTIVITY MODES',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ActivityMode(
                    icon: Icons.directions_walk_rounded,
                    label: 'Walking',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ActivityMode(
                    icon: Icons.directions_run_rounded,
                    label: 'Running',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityMode extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActivityMode({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: vybeSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Icon(icon, color: vybePurple, size: 30),
          const SizedBox(height: 9),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// CHALLENGES SCREEN

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VybeHeader(
              title: 'Challenges',
              subtitle: 'Push yourself. Earn rewards.',
            ),
            const SizedBox(height: 25),
            _ChallengeCard(
              title: 'Daily Steps',
              description: 'Reach 10,000 steps today.',
              reward: '30 Tokens',
              icon: Icons.directions_walk_rounded,
            ),
            const SizedBox(height: 13),
            _ChallengeCard(
              title: 'Running Rookie',
              description: 'Complete your first 2 km run.',
              reward: '25 Tokens',
              icon: Icons.directions_run_rounded,
            ),
            const SizedBox(height: 13),
            _ChallengeCard(
              title: 'Consistency',
              description: 'Stay active for 7 consecutive days.',
              reward: '50 Tokens',
              icon: Icons.local_fire_department_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final String title;
  final String description;
  final String reward;
  final IconData icon;

  const _ChallengeCard({
    required this.title,
    required this.description,
    required this.reward,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: vybeSurface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: vybePurple, size: 30),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text(description,
                    style: const TextStyle(color: vybeMuted,
                        fontSize: 12)),
                const SizedBox(height: 7),
                Text(reward,
                    style: const TextStyle(color: vybePurple,
                        fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// LEADERBOARD SCREEN

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VybeHeader(
              title: 'Leaderboard',
              subtitle: 'See how you rank against the world.',
            ),
            const SizedBox(height: 22),
            const Row(
              children: [
                _RankChip(label: 'Global', active: true),
                SizedBox(width: 8),
                _RankChip(label: 'Country'),
                SizedBox(width: 8),
                _RankChip(label: 'Friends'),
              ],
            ),
            const SizedBox(height: 25),
            const Center(
              child: Column(
                children: [
                  Icon(Icons.emoji_events_rounded,
                      color: vybePurple, size: 55),
                  SizedBox(height: 10),
                  Text('TOP 100',
                      style: TextStyle(fontSize: 23,
                          fontWeight: FontWeight.w900)),
                  Text('Compete. Progress. Rise.',
                      style: TextStyle(color: vybeMuted)),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: vybeSurface,
                borderRadius: BorderRadius.circular(17),
              ),
              child: const Column(
                children: [
                  Icon(Icons.leaderboard_rounded,
                      color: vybePurple, size: 35),
                  SizedBox(height: 10),
                  Text('Global rankings coming soon',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text('Your progress will be ranked here.',
                      style: TextStyle(color: vybeMuted,
                          fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankChip extends StatelessWidget {
  final String label;
  final bool active;

  const _RankChip({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: active ? vybePurple : vybeSurface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: active ? Colors.white : vybeMuted,
          ),
        ),
      ),
    );
  }
}

// PROFILE SCREEN

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: vybeSurface,
        title: const Text('Log out?'),
        content: const Text('Are you sure you want to log out of VYBE?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Log out',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await Supabase.instance.client.auth.signOut();
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VybeHeader(
              title: 'My Profile',
              subtitle: 'Your journey. Your achievements.',
            ),
            const SizedBox(height: 30),
            const Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 43,
                    backgroundColor: vybeSurface,
                    child: Icon(
                      Icons.person_rounded,
                      color: vybePurple,
                      size: 45,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'VYBE Member',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Level 01 • Newcomer',
                    style: TextStyle(color: vybeMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _ProfileOption(
              icon: Icons.emoji_events_outlined,
              title: 'My Achievements',
            ),
            _ProfileOption(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Token Wallet',
            ),
            _ProfileOption(
              icon: Icons.settings_outlined,
              title: 'Settings',
            ),
            _ProfileOption(
              icon: Icons.help_outline_rounded,
              title: 'Help and Support',
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => _logout(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: vybeSurface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.logout_rounded, color: Colors.redAccent),
                    SizedBox(width: 13),
                    Expanded(
                      child: Text(
                        'Log Out',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: vybeMuted),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ProfileOption({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: vybeSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: vybePurple),
          const SizedBox(width: 13),
          Expanded(
            child: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          const Icon(Icons.chevron_right_rounded, color: vybeMuted),
        ],
      ),
    );
  }
}