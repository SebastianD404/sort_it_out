import 'package:flutter/material.dart';

import '../../data/progress_database.dart';
import '../../models/leaderboard_entry.dart';
import '../navigation/phone_navigation_bar.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  bool _isLoading = true;
  List<LeaderboardEntry> _entries = <LeaderboardEntry>[];
  int? _activeUserId;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    final ProgressDatabase db = ProgressDatabase.instance;
    final List<LeaderboardEntry> entries =
        await db.getLeaderboardEntries(limit: 50);
    final int? activeUserId = await db.getActiveUserId();

    if (!mounted) {
      return;
    }

    setState(() {
      _entries = entries;
      _activeUserId = activeUserId;
      _isLoading = false;
    });
  }

  Color _rankColor(int rank) {
    switch (rank) {
      case 1:
        return const Color(0xFFFFD54F);
      case 2:
        return const Color(0xFFB0BEC5);
      case 3:
        return const Color(0xFFFFB74D);
      default:
        return const Color(0xFFE3EAF0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: const Color(0xFF0B3A53),
        foregroundColor: Colors.white,
      ),
      bottomNavigationBar: const PhoneNavigationBar(currentIndex: 2),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[Color(0xFFE8F1F8), Color(0xFFF8FBFF)],
          ),
        ),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _entries.isEmpty
                ? const Center(
                    child: Text(
                      'No leaderboard data yet.\nPlay levels to generate rankings.',
                      textAlign: TextAlign.center,
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _loadLeaderboard,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
                      itemCount: _entries.length,
                      itemBuilder: (BuildContext context, int index) {
                        final LeaderboardEntry entry = _entries[index];
                        final int rank = index + 1;
                        final bool isMe = entry.userId == _activeUserId;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: isMe
                                ? const Color(0xFFE4F6E8)
                                : const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isMe
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFFDCE5EF),
                              width: isMe ? 1.6 : 1,
                            ),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x16000000),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            leading: CircleAvatar(
                              backgroundColor: _rankColor(rank),
                              child: Text(
                                '$rank',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1C2630),
                                ),
                              ),
                            ),
                            title: Text(
                              isMe ? '${entry.username} (You)' : entry.username,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            subtitle: Text(
                              'Highest Level: ${entry.highestLevel}   |   Stars: ${entry.totalStars}',
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                const Text(
                                  'Best Score',
                                  style: TextStyle(fontSize: 11),
                                ),
                                Text(
                                  '${entry.totalBestScore}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                    color: Color(0xFF0B3A53),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
      ),
    );
  }
}
