import 'package:flutter/material.dart';

import '../data/progress_database.dart';
import '../features/navigation/phone_navigation_bar.dart';
import '../models/leaderboard_entry.dart';

// ── Main screen ──────────────────────────────────────────────────────────────
class LeaderboardScreen extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  final int? currentUserId;
  final Future<void> Function()? onRefresh;

  const LeaderboardScreen({
    super.key,
    required this.entries,
    this.currentUserId,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final sorted = [...entries]
      ..sort((a, b) => b.totalBestScore.compareTo(a.totalBestScore));
    final top3 = sorted.take(3).toList();

    return Scaffold(
      backgroundColor: _Eco.cream,
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: sorted.isEmpty
                  ? const _EmptyState()
                  : (onRefresh != null
                        ? RefreshIndicator(
                            onRefresh: onRefresh!,
                            child: ListView(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                20,
                                16,
                                24,
                              ),
                              physics: const BouncingScrollPhysics(),
                              children: <Widget>[
                                _Podium(top3: top3),
                                const SizedBox(height: 24),
                                const _SectionLabel(text: 'All Players'),
                                const SizedBox(height: 12),
                                ...List.generate(sorted.length, (i) {
                                  final e = sorted[i];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: _RankCard(
                                      rank: i + 1,
                                      entry: e,
                                      isCurrentUser:
                                          currentUserId != null &&
                                          e.userId == currentUserId,
                                    ),
                                  );
                                }),
                              ],
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                            physics: const BouncingScrollPhysics(),
                            children: <Widget>[
                              _Podium(top3: top3),
                              const SizedBox(height: 24),
                              const _SectionLabel(text: 'All Players'),
                              const SizedBox(height: 12),
                              ...List.generate(sorted.length, (i) {
                                final e = sorted[i];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: _RankCard(
                                    rank: i + 1,
                                    entry: e,
                                    isCurrentUser:
                                        currentUserId != null &&
                                        e.userId == currentUserId,
                                  ),
                                );
                              }),
                            ],
                          )),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const PhoneNavigationBar(currentIndex: 2),
    );
  }
}

class LeaderboardRouteScreen extends StatefulWidget {
  const LeaderboardRouteScreen({super.key});

  @override
  State<LeaderboardRouteScreen> createState() => _LeaderboardRouteScreenState();
}

class _LeaderboardRouteScreenState extends State<LeaderboardRouteScreen> {
  bool _isLoading = true;
  bool _hasError = false;
  List<LeaderboardEntry> _entries = <LeaderboardEntry>[];
  int? _activeUserId;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final ProgressDatabase db = ProgressDatabase.instance;
      final List<LeaderboardEntry> entries = await db.getLeaderboardEntries(
        limit: 50,
      );
      final int? activeUserId = await db.getActiveUserId();

      if (!mounted) {
        return;
      }

      setState(() {
        _entries = entries;
        _activeUserId = activeUserId;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: _Eco.cream,
        bottomNavigationBar: const PhoneNavigationBar(currentIndex: 2),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_hasError) {
      return Scaffold(
        backgroundColor: _Eco.cream,
        bottomNavigationBar: const PhoneNavigationBar(currentIndex: 2),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Unable to load leaderboard.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _loadLeaderboard,
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return LeaderboardScreen(
      entries: _entries,
      currentUserId: _activeUserId,
      onRefresh: _loadLeaderboard,
    );
  }
}

// ── Theme tokens (scoped) ────────────────────────────────────────────────────
class _Eco {
  static const forest = Color(0xFF1F5D3A);
  static const forestDark = Color(0xFF143D26);
  static const leaf = Color(0xFF4CAF6D);
  static const leafLight = Color(0xFFE7F4EC);
  static const cream = Color(0xFFF6F4EA);
  static const card = Colors.white;
  static const gold = Color(0xFFE3B23C);
  static const silver = Color(0xFFB6BFC7);
  static const bronze = Color(0xFFCD7F32);
  static const textDark = Color(0xFF1B2A24);
  static const textMuted = Color(0xFF6B7A73);
  static const border = Color(0xFFE6E9E4);
  static const chip = Color(0xFFF1F4EE);
}

// ── Header ───────────────────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_Eco.forest, _Eco.forestDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Leaderboard',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Top eco-sorters this season',
                style: TextStyle(color: Color(0xFFB9D6C5), fontSize: 12),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: const [
                Icon(Icons.eco, color: Colors.white, size: 14),
                SizedBox(width: 4),
                Text(
                  'ECO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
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

// ── Podium for top 3 ─────────────────────────────────────────────────────────
class _Podium extends StatelessWidget {
  final List<LeaderboardEntry> top3;
  const _Podium({required this.top3});

  @override
  Widget build(BuildContext context) {
    LeaderboardEntry? at(int i) => i < top3.length ? top3[i] : null;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
      decoration: BoxDecoration(
        color: _Eco.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: _PodiumColumn(
              entry: at(1),
              rank: 2,
              height: 92,
              color: _Eco.silver,
            ),
          ),
          Expanded(
            child: _PodiumColumn(
              entry: at(0),
              rank: 1,
              height: 120,
              color: _Eco.gold,
              crowned: true,
            ),
          ),
          Expanded(
            child: _PodiumColumn(
              entry: at(2),
              rank: 3,
              height: 76,
              color: _Eco.bronze,
            ),
          ),
        ],
      ),
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  final LeaderboardEntry? entry;
  final int rank;
  final double height;
  final Color color;
  final bool crowned;
  const _PodiumColumn({
    required this.entry,
    required this.rank,
    required this.height,
    required this.color,
    this.crowned = false,
  });

  @override
  Widget build(BuildContext context) {
    final name = entry?.username ?? '—';
    final score = entry?.totalBestScore ?? 0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 22,
          child: crowned
              ? const Icon(Icons.workspace_premium, color: _Eco.gold, size: 22)
              : null,
        ),
        const SizedBox(height: 4),
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _Eco.leafLight,
            border: Border.all(color: color, width: 3),
          ),
          alignment: Alignment.center,
          child: Text(
            name.isNotEmpty ? name[0].toUpperCase() : '?',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: _Eco.forest,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: _Eco.textDark,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '$score pts',
          style: const TextStyle(color: _Eco.textMuted, fontSize: 11),
        ),
        const SizedBox(height: 8),
        Container(
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color.withValues(alpha: 0.95),
                color.withValues(alpha: 0.65),
              ],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
          ),
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            '$rank',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Section label ────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel({required this.text});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: _Eco.leaf,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: _Eco.textDark,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

// ── Rank card row ────────────────────────────────────────────────────────────
class _RankCard extends StatelessWidget {
  final int rank;
  final LeaderboardEntry entry;
  final bool isCurrentUser;
  const _RankCard({
    required this.rank,
    required this.entry,
    required this.isCurrentUser,
  });

  Color _rankColor() {
    switch (rank) {
      case 1:
        return _Eco.gold;
      case 2:
        return _Eco.silver;
      case 3:
        return _Eco.bronze;
      default:
        return _Eco.leaf;
    }
  }

  @override
  Widget build(BuildContext context) {
    final highlight = isCurrentUser;
    final rc = _rankColor();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: highlight ? _Eco.leafLight : _Eco.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: highlight ? _Eco.leaf : _Eco.border,
          width: highlight ? 1.6 : 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: rc,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: rc.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              '$rank',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 15,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        entry.username,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: _Eco.textDark,
                        ),
                      ),
                    ),
                    if (isCurrentUser) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _Eco.leaf,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'YOU',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _MetaChip(
                      icon: Icons.local_fire_department_rounded,
                      label: 'Lv ${entry.highestLevel}',
                    ),
                    const SizedBox(width: 6),
                    _MetaChip(
                      icon: Icons.star_rounded,
                      label: '${entry.totalStars}',
                      iconColor: _Eco.gold,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'BEST',
                style: TextStyle(
                  color: _Eco.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${entry.totalBestScore}',
                style: const TextStyle(
                  color: _Eco.forest,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;
  const _MetaChip({required this.icon, required this.label, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _Eco.chip,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: iconColor ?? _Eco.forest),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _Eco.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Empty state ──────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: _Eco.leafLight,
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                size: 30,
                color: _Eco.forest,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'No scores yet',
              style: TextStyle(
                color: _Eco.textDark,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Be the first to play and claim the top spot!',
              textAlign: TextAlign.center,
              style: TextStyle(color: _Eco.textMuted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
