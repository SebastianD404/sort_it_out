import 'package:flutter/material.dart';

import '../../data/game_seed_data.dart';
import '../../data/progress_database.dart';
import '../../models/game_screen_result.dart';
import '../../models/level.dart';
import '../../models/level_result.dart';
import '../game/game_screen.dart';

class LevelMapScreen extends StatefulWidget {
  const LevelMapScreen({super.key});

  @override
  State<LevelMapScreen> createState() => _LevelMapScreenState();
}

class _LevelMapScreenState extends State<LevelMapScreen> {
  int _highestUnlockedLevel = 1;
  bool _isLoadingProgress = true;
  final Map<int, LevelResult> _latestResults = <int, LevelResult>{};
  final Map<int, int> _bestScores = <int, int>{};
  String _playerName = 'Player';
  int _totalStars = 0;
  int _totalBestScore = 0;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final ProgressDatabase db = ProgressDatabase.instance;
    final int highestUnlockedLevel = await db.getHighestUnlockedLevel();
    final Map<int, LevelResult> latestResults = await db.getLatestResultsByLevel();
    final Map<int, int> bestScores = await db.getBestScoresByLevel();
    final String playerName = await db.getPlayerName();
    final int totalStars = await db.getTotalStars();
    final int totalBestScore = await db.getTotalBestScoreSum();

    if (!mounted) {
      return;
    }

    setState(() {
      _highestUnlockedLevel = highestUnlockedLevel.clamp(1, GameSeedData.levels.length);
      _latestResults
        ..clear()
        ..addAll(latestResults);
      _bestScores
        ..clear()
        ..addAll(bestScores);
      _playerName = playerName;
      _totalStars = totalStars;
      _totalBestScore = totalBestScore;
      _isLoadingProgress = false;
    });
  }

  Future<void> _openLevel(Level level) async {
    if (level.levelNumber > _highestUnlockedLevel) {
      return;
    }

    final GameScreenResult? gameResult = await Navigator.of(context)
        .push<GameScreenResult>(
          MaterialPageRoute(
            builder: (_) => GameScreen(level: level),
          ),
        );

    if (gameResult == null || !mounted) {
      return;
    }

    await _handleLevelCompletionFlow(level: level, gameResult: gameResult);
  }

  Future<void> _handleLevelCompletionFlow({
    required Level level,
    required GameScreenResult gameResult,
  }) async {
    await _applyGameResult(level: level, gameResult: gameResult);

    if (!mounted || gameResult.action != GameResultAction.next) {
      return;
    }

    final int nextIndex = level.levelNumber;
    if (nextIndex >= GameSeedData.levels.length) {
      return;
    }

    final Level nextLevel = GameSeedData.levels[nextIndex];
    final GameScreenResult? nextResult = await _showNextLevelTransition(nextLevel);
    if (nextResult == null || !mounted) {
      return;
    }

    await _handleLevelCompletionFlow(level: nextLevel, gameResult: nextResult);
  }

  Future<void> _applyGameResult({
    required Level level,
    required GameScreenResult gameResult,
  }) async {
    final LevelResult result = gameResult.result;

    setState(() {
      _latestResults[level.levelNumber] = result;
      final int existingBest = _bestScores[level.levelNumber] ?? 0;
      if (result.score > existingBest) {
        _bestScores[level.levelNumber] = result.score;
      }

      if (result.didWin && level.levelNumber == _highestUnlockedLevel) {
        _highestUnlockedLevel =
            (_highestUnlockedLevel + 1).clamp(1, GameSeedData.levels.length).toInt();
      }
    });

    final ProgressDatabase db = ProgressDatabase.instance;
    await db.saveLevelResult(result);
    await db.saveHighestUnlockedLevel(_highestUnlockedLevel);

    final int totalStars = await db.getTotalStars();
    final int totalBestScore = await db.getTotalBestScoreSum();

    if (!mounted) {
      return;
    }

    setState(() {
      _totalStars = totalStars;
      _totalBestScore = totalBestScore;
    });
  }

  Future<GameScreenResult?> _showNextLevelTransition(Level nextLevel) async {
    if (!mounted) {
      return null;
    }

    return Navigator.of(context).push<GameScreenResult>(
      PageRouteBuilder<GameScreenResult>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            GameScreen(level: nextLevel),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Level> levels = GameSeedData.levels;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('SortIt Out - Level Trail'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: _isLoadingProgress
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                // Fullscreen level trail background image
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/background/leveltrail.png',
                    fit: BoxFit.cover,
                  ),
                ),

                // Semi-transparent overlay to ensure cards remain readable
                Positioned.fill(
                  child: Container(
                    color: Colors.white.withAlpha(153),
                  ),
                ),

                // Foreground content
                Column(
                  children: [
                    _PlayerProfileCard(
                      playerName: _playerName,
                      totalStars: _totalStars,
                      totalBestScore: _totalBestScore,
                    ),
                    _MapSummaryCard(highestUnlockedLevel: _highestUnlockedLevel),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                        itemBuilder: (context, index) {
                          final Level level = levels[index];
                          final bool isUnlocked = level.levelNumber <= _highestUnlockedLevel;
                          final bool isLeft = index.isEven;
                          final LevelResult? latestResult = _latestResults[level.levelNumber];
                          final int? bestScore = _bestScores[level.levelNumber];

                          return Align(
                            alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
                            child: SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.78,
                              child: _LevelNode(
                                level: level,
                                isUnlocked: isUnlocked,
                                latestResult: latestResult,
                                bestScore: bestScore,
                                onTap: () => _openLevel(level),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Align(
                            alignment: index.isEven ? Alignment.centerRight : Alignment.centerLeft,
                            child: Container(
                              width: 48,
                              height: 28,
                              margin: const EdgeInsets.symmetric(vertical: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(99),
                                color: const Color(0xFFB7D7A8),
                              ),
                            ),
                          );
                        },
                        itemCount: levels.length,
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _MapSummaryCard extends StatelessWidget {
  const _MapSummaryCard({required this.highestUnlockedLevel});

  final int highestUnlockedLevel;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD3E2C7)),
      ),
      child: Row(
        children: [
          const Icon(Icons.route, color: Color(0xFF2E7D32)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Levels 1-5: House, 6-10: Street, 11-15: Library/Corridor/Canteen/Classroom/Science Lab.',
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayerProfileCard extends StatelessWidget {
  const _PlayerProfileCard({
    required this.playerName,
    required this.totalStars,
    required this.totalBestScore,
  });

  final String playerName;
  final int totalStars;
  final int totalBestScore;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8DCA9)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            child: Icon(Icons.person),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  playerName,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 2),
                Text(
                  'Stars: $totalStars | Total best score: $totalBestScore',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelNode extends StatelessWidget {
  const _LevelNode({
    required this.level,
    required this.isUnlocked,
    required this.latestResult,
    required this.bestScore,
    required this.onTap,
  });

  final Level level;
  final bool isUnlocked;
  final LevelResult? latestResult;
  final int? bestScore;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool wonLastAttempt = latestResult?.didWin ?? false;

    return InkWell(
      onTap: isUnlocked ? onTap : null,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isUnlocked ? Colors.white : const Color(0xFFE5E8E2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: wonLastAttempt
                ? const Color(0xFF3C8D40)
                : const Color(0xFFD1D8C9),
            width: wonLastAttempt ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor:
                  isUnlocked ? const Color(0xFF2E7D32) : const Color(0xFF9BA59A),
              foregroundColor: Colors.white,
              child: Text('${level.levelNumber}'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Level ${level.levelNumber} - ${level.locationName}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    'Target: ${level.targetItemsToSort} | '
                    'Max contamination: ${level.maxContaminationPercent.toStringAsFixed(0)}%',
                    style: const TextStyle(fontSize: 12),
                  ),
                  if ((bestScore ?? 0) > 0)
                    Text(
                      'Best score: $bestScore',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                ],
              ),
            ),
            Icon(
              isUnlocked ? Icons.play_arrow : Icons.lock,
              color: isUnlocked ? const Color(0xFF2E7D32) : const Color(0xFF8E968D),
            ),
          ],
        ),
      ),
    );
  }
}

class _NextLevelLoadingDialog extends StatefulWidget {
  const _NextLevelLoadingDialog();

  @override
  State<_NextLevelLoadingDialog> createState() => _NextLevelLoadingDialogState();
}

class _NextLevelLoadingDialogState extends State<_NextLevelLoadingDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();

    // Auto-dismiss after 1.5 seconds
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFD4DCC0), width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.eco,
                color: Color(0xFF3E7A4E),
                size: 48,
              ),
              const SizedBox(height: 16),
              const Text(
                'Preparing Next Level...',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2A4A35),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Get ready to sort more waste!',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF6B7A5E),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
