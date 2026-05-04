import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/game_seed_data.dart';
import '../../data/level_theme.dart';
import '../../data/progress_database.dart';
import '../../data/star_rating.dart';
import '../../models/game_screen_result.dart';
import '../../models/level.dart';
import '../../models/level_result.dart';
import '../../screens/game_demo.dart';
import '../../widgets/stage_completion_modal.dart';
import 'widgets/level_node.dart';

class LevelTrailScreen extends StatefulWidget {
  const LevelTrailScreen({super.key});

  @override
  State<LevelTrailScreen> createState() => _LevelTrailScreenState();
}

class _LevelTrailScreenState extends State<LevelTrailScreen> {
  // Normalized anchor points along the street in your background image.
  // Tweak any value; nodes + trail will follow automatically.
  static const List<Offset> _anchors = [
    Offset(0.30, 0.96), // 1
    Offset(0.40, 0.84), // 2
    Offset(0.62, 0.81), // 3
    Offset(0.80, 0.74), // 4
    Offset(0.54, 0.68), // 5
    Offset(0.34, 0.63), // 6
    Offset(0.15, 0.54), // 7
    Offset(0.35, 0.48), // 8
    Offset(0.62, 0.54), // 9
    Offset(0.86, 0.53), // 10
    Offset(0.76, 0.39), // 11
    Offset(0.47, 0.35), // 12
    Offset(0.22, 0.30), // 13
    Offset(0.41, 0.21), // 14
    Offset(0.64, 0.20), // 15
  ];

  int _highestUnlockedLevel = 1;
  bool _isLoadingProgress = true;
  final Map<int, LevelResult> _latestResults = <int, LevelResult>{};
  final Map<int, int> _bestScores = <int, int>{};
  final Map<int, int> _bestStars = <int, int>{};
  String _playerName = 'Player';
  int _totalStars = 0;
  int _totalBestScore = 0;

  // Staged trail rendering: 1) background, 2) path, 3) nodes, 4) node floating.
  bool _backgroundStageReady = false;
  bool _showPathStage = false;
  bool _showNodesStage = false;
  bool _enableNodeAnimations = false;
  bool _stagePipelineStarted = false;
  final TransformationController _mapController = TransformationController();
  int _lastAutoFocusedLevel = -1;
  Size _lastAutoFocusViewport = Size.zero;

  void _autoFocusOnCurrentLevel({
    required double viewportWidth,
    required double viewportHeight,
    required double mapWidth,
    required double mapHeight,
  }) {
    final int focusLevel = _highestUnlockedLevel.clamp(
      1,
      GameSeedData.levels.length,
    );
    final int index = (focusLevel - 1).clamp(0, _anchors.length - 1);
    final Offset anchor = _anchors[index];

    final double targetX = anchor.dx * mapWidth;
    final double targetY = anchor.dy * mapHeight;

    final double desiredTx = (viewportWidth * 0.5) - targetX;
    final double desiredTy = (viewportHeight * 0.72) - targetY;

    final double minTx = viewportWidth - mapWidth;
    final double minTy = viewportHeight - mapHeight;

    final double tx = desiredTx.clamp(minTx, 0.0);
    final double ty = desiredTy.clamp(minTy, 0.0);

    _mapController.value = Matrix4.identity()..translateByDouble(tx, ty, 0, 1);
  }

  @override
  void initState() {
    super.initState();
    _loadProgress();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _precacheLevelBackgrounds();
      _markBackgroundReady();
    });
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  String get _avatarName {
    final String trimmed = _playerName.trim();
    if (trimmed.isEmpty || trimmed == 'Player') {
      return 'Player';
    }
    return trimmed;
  }

  Future<void> _loadProgress() async {
    final ProgressDatabase db = ProgressDatabase.instance;
    try {
      final List<Object> values = await Future.wait<Object>(<Future<Object>>[
        db.getHighestUnlockedLevel(),
        db.getLatestResultsByLevel(),
        db.getBestScoresByLevel(),
        db.getPlayerName(),
        db.getTotalBestScoreSum(),
      ]).timeout(const Duration(seconds: 4));

      if (!mounted) {
        return;
      }

      final int highestUnlockedLevel = values[0] as int;
      final Map<int, LevelResult> latestResults =
          values[1] as Map<int, LevelResult>;
      final Map<int, int> bestScores = values[2] as Map<int, int>;
      final String playerName = values[3] as String;
      final int totalBestScore = values[4] as int;

      final Map<int, LevelResult> loadedResults =
          Map<int, LevelResult>.from(latestResults);
      final int sequentialUnlockedLevel =
          _calculateHighestUnlockedLevelFromResults(loadedResults)
              .clamp(1, GameSeedData.levels.length);

      setState(() {
        _latestResults
          ..clear()
          ..addAll(loadedResults);
        _bestScores
          ..clear()
          ..addAll(bestScores);
        _bestStars
          ..clear()
          ..addAll(_calculateBestStarsForAllLevels());
        _playerName = playerName;
        _highestUnlockedLevel = sequentialUnlockedLevel;
        _totalStars = _calculateTotalStars();
        _totalBestScore = totalBestScore;
      });

      if (sequentialUnlockedLevel != highestUnlockedLevel) {
        unawaited(db.saveHighestUnlockedLevel(sequentialUnlockedLevel));
      }
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _highestUnlockedLevel = 1;
        _latestResults.clear();
        _bestScores.clear();
        _bestStars.clear();
        _playerName = 'Player';
        _totalStars = 0;
        _totalBestScore = 0;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Progress loading is taking too long. Using default state.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingProgress = false;
        });
      }
    }
  }

  Future<void> _precacheLevelBackgrounds() async {
    final Set<String> assets = <String>{
      LevelTheme.house.backgroundImageAsset,
      LevelTheme.street.backgroundImageAsset,
      LevelTheme.library.backgroundImageAsset,
      LevelTheme.corridor.backgroundImageAsset,
      LevelTheme.canteen.backgroundImageAsset,
      LevelTheme.classroom.backgroundImageAsset,
      LevelTheme.scienceLab.backgroundImageAsset,
    };

    for (final String asset in assets) {
      precacheImage(AssetImage(asset), context);
    }
  }

  void _markBackgroundReady() {
    if (_backgroundStageReady) {
      return;
    }

    setState(() {
      _backgroundStageReady = true;
    });
    _startStagePipeline();
  }

  Future<void> _startStagePipeline() async {
    if (_stagePipelineStarted) {
      return;
    }

    _stagePipelineStarted = true;

    await Future<void>.delayed(const Duration(milliseconds: 16));
    if (!mounted) {
      return;
    }
    setState(() {
      _showPathStage = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 16));
    if (!mounted) {
      return;
    }
    setState(() {
      _showNodesStage = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 140));
    if (!mounted) {
      return;
    }
    setState(() {
      _enableNodeAnimations = true;
    });
  }

  Future<void> _openLevel(Level level) async {
    debugPrint('TrailScreen: open level ${level.levelNumber}');
    if (level.levelNumber > _highestUnlockedLevel) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This level is locked. Complete earlier levels first.'),
          duration: Duration(milliseconds: 1400),
        ),
      );
      return;
    }

    final GameScreenResult? gameResult = await Navigator.of(context)
        .push<GameScreenResult>(
          MaterialPageRoute<GameScreenResult>(
            builder: (_) => LevelLaunchScreen(level: level),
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

    if (!mounted) {
      return;
    }

    if (gameResult.action != GameResultAction.next) {
      return;
    }

    final int nextIndex = level.levelNumber;
    if (nextIndex < GameSeedData.levels.length) {
      final Level nextLevel = GameSeedData.levels[nextIndex];
      final GameScreenResult? nextResult = await _showNextLevelTransition(
        nextLevel,
      );
      if (nextResult == null || !mounted) {
        return;
      }
      await _handleLevelCompletionFlow(level: nextLevel, gameResult: nextResult);
      return;
    }

    if (level.levelNumber == GameSeedData.levels.length) {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => const StageCompletionModal(),
      );
    }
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

      _bestStars[level.levelNumber] = result.didWin
          ? StarRating.calculateFromResult(result)
          : 0;

      _highestUnlockedLevel = _calculateHighestUnlockedLevelFromResults(
        _latestResults,
      ).clamp(1, GameSeedData.levels.length);

      _totalStars = _calculateTotalStars();
    });

    final ProgressDatabase db = ProgressDatabase.instance;
    await db.saveLevelResult(result);
    await db.saveHighestUnlockedLevel(_highestUnlockedLevel);
    final int totalBestScore = await db.getTotalBestScoreSum();

    if (!mounted) {
      return;
    }

    setState(() {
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
            LevelLaunchScreen(level: nextLevel),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  int _starsForLevel(Level level) {
    // Return best stars ever earned for this level
    return _bestStars[level.levelNumber] ?? 0;
  }

  int _calculateHighestUnlockedLevelFromResults(
    Map<int, LevelResult> results,
  ) {
    int unlockedLevel = 1;
    for (final Level level in GameSeedData.levels) {
      final LevelResult? result = results[level.levelNumber];
      if (result == null || !result.didWin) {
        break;
      }
      unlockedLevel = (level.levelNumber + 1).clamp(
        1,
        GameSeedData.levels.length,
      );
    }
    return unlockedLevel;
  }

  Map<int, int> _calculateBestStarsForAllLevels() {
    final Map<int, int> bestStars = <int, int>{};
    for (final Level level in GameSeedData.levels) {
      final LevelResult? latestResult = _latestResults[level.levelNumber];
      if (latestResult == null || !latestResult.didWin) {
        bestStars[level.levelNumber] = 0;
      } else {
        bestStars[level.levelNumber] = StarRating.calculateFromResult(
          latestResult,
        );
      }
    }
    return bestStars;
  }

  int _calculateTotalStars() {
    int total = 0;
    for (final Level level in GameSeedData.levels) {
      total += _starsForLevel(level);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final List<Level> levels = GameSeedData.levels;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Level Trail'),
        backgroundColor: const Color(0xFF2F6F3E),
        foregroundColor: Colors.white,
      ),
      body: _isLoadingProgress
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: <Widget>[
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(Icons.emoji_events, color: Color(0xFFF0A500)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '$_avatarName | Stars: $_totalStars | Best Score: $_totalBestScore',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 2, 10, 10),
                    child: LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints constraints) {
                        final int nodeCount = levels.length.clamp(
                          0,
                          _anchors.length,
                        );
                        final bool isCompactMobile =
                            constraints.maxWidth <= 430;
                        final double nodeSlotWidth = isCompactMobile ? 88 : 110;
                        final double nodeTopOffset = isCompactMobile ? 50 : 58;
                        final double regularNodeSize = isCompactMobile
                            ? 50
                            : 60;
                        final double currentNodeSize = isCompactMobile
                            ? 58
                            : 68;
                        final double labelMaxWidth = isCompactMobile ? 84 : 108;
                        final double labelFontSize = isCompactMobile ? 9 : 10;

                        final double mapWidth = constraints.maxWidth;
                        final double mapHeight = math.max(
                          constraints.maxHeight * 1.35,
                          mapWidth * 1.78,
                        );

                        final bool shouldAutoFocus =
                            _lastAutoFocusedLevel != _highestUnlockedLevel ||
                            _lastAutoFocusViewport !=
                                Size(
                                  constraints.maxWidth,
                                  constraints.maxHeight,
                                );
                        if (shouldAutoFocus) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (!mounted) {
                              return;
                            }
                            _autoFocusOnCurrentLevel(
                              viewportWidth: constraints.maxWidth,
                              viewportHeight: constraints.maxHeight,
                              mapWidth: mapWidth,
                              mapHeight: mapHeight,
                            );
                            _lastAutoFocusedLevel = _highestUnlockedLevel;
                            _lastAutoFocusViewport = Size(
                              constraints.maxWidth,
                              constraints.maxHeight,
                            );
                          });
                        }

                        final List<Offset> anchorPoints = List<Offset>.generate(
                          nodeCount,
                          (int index) {
                            final Offset anchor = _anchors[index];
                            return Offset(
                              anchor.dx * mapWidth,
                              anchor.dy * mapHeight,
                            );
                          },
                        );

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: InteractiveViewer(
                            transformationController: _mapController,
                            panEnabled: true,
                            scaleEnabled: false,
                            constrained: false,
                            boundaryMargin: EdgeInsets.zero,
                            minScale: 1,
                            maxScale: 1,
                            clipBehavior: Clip.hardEdge,
                            child: SizedBox(
                              width: mapWidth,
                              height: mapHeight,
                              child: Stack(
                                children: <Widget>[
                                  Positioned.fill(
                                    child: RepaintBoundary(
                                      child: Image.asset(
                                        'assets/images/background/leveltrail.png',
                                        fit: BoxFit.fill,
                                        gaplessPlayback: true,
                                        errorBuilder:
                                            (
                                              BuildContext context,
                                              Object error,
                                              StackTrace? stackTrace,
                                            ) {
                                              return Container(
                                                color: Colors.red.shade50,
                                                alignment: Alignment.center,
                                                child: const Text(
                                                  'Background asset failed to load',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              );
                                            },
                                      ),
                                    ),
                                  ),
                                  // Trail path painter
                                  Positioned.fill(
                                    child: CustomPaint(
                                      painter: TrailPainter(
                                        anchors: _anchors,
                                        canvasSize: Size(mapWidth, mapHeight),
                                        unlockedThrough: _highestUnlockedLevel,
                                        nodeRadius: 28,
                                      ),
                                    ),
                                  ),
                                  if (_backgroundStageReady)
                                    Positioned.fill(
                                      child: IgnorePointer(
                                        child: DecoratedBox(
                                          decoration: const BoxDecoration(
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (_showPathStage)
                                    Positioned.fill(
                                      child: RepaintBoundary(
                                        child: CustomPaint(
                                          painter: _WindingTrailPainter(
                                            anchorPoints,
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (_showNodesStage)
                                    ...List<Widget>.generate(nodeCount, (
                                      int index,
                                    ) {
                                      final Level level = levels[index];
                                      final Offset anchor = anchorPoints[index];
                                      final bool isLocked =
                                          level.levelNumber >
                                          _highestUnlockedLevel;
                                      final bool isCurrent =
                                          level.levelNumber ==
                                          _highestUnlockedLevel;
                                      final int starsEarned = _starsForLevel(
                                        level,
                                      );

                                      return Positioned(
                                        left: anchor.dx - (nodeSlotWidth / 2),
                                        top: anchor.dy - nodeTopOffset,
                                        width: nodeSlotWidth,
                                        child: RepaintBoundary(
                                          child: LevelNode(
                                            levelNumber: level.levelNumber,
                                            locationName: level.locationName,
                                            isLocked: isLocked,
                                            isCurrent: isCurrent,
                                            starsEarned: starsEarned,
                                            showAvatar: isCurrent,
                                            avatarName: _avatarName,
                                            regularNodeSize: regularNodeSize,
                                            currentNodeSize: currentNodeSize,
                                            labelMaxWidth: labelMaxWidth,
                                            labelFontSize: labelFontSize,
                                            showLocationLabel:
                                                !isCompactMobile ||
                                                !isLocked ||
                                                isCurrent,
                                            enableFloatingAnimation:
                                                _enableNodeAnimations,
                                            onTap: isLocked
                                                ? null
                                                : () => _openLevel(level),
                                          ),
                                        ),
                                      );
                                    }),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class LevelLaunchScreen extends StatefulWidget {
  const LevelLaunchScreen({required this.level, super.key});

  final Level level;

  @override
  State<LevelLaunchScreen> createState() => _LevelLaunchScreenState();
}

class _LevelLaunchScreenState extends State<LevelLaunchScreen> {
  bool _started = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _started) {
        return;
      }
      _started = true;
      _launchLevel();
    });
  }

  Future<void> _launchLevel() async {
    debugPrint('LevelLaunchScreen: launching level ${widget.level.levelNumber}');
    final LevelTheme theme = LevelTheme.forLevel(widget.level.levelNumber);
    await precacheImage(AssetImage(theme.backgroundImageAsset), context);
    debugPrint('LevelLaunchScreen: precache complete for ${widget.level.levelNumber}');

    if (!mounted) {
      return;
    }

    final GameScreenResult? result = await Navigator.of(context)
        .push<GameScreenResult>(
          MaterialPageRoute<GameScreenResult>(
            builder: (_) => DemoGameScreen(level: widget.level),
          ),
        );

    if (!mounted) {
      return;
    }

    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(235),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const <Widget>[
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text(
                'Loading level...',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TrailPainter extends CustomPainter {
  final List<Offset> anchors; // normalized 0..1
  final Size canvasSize; // pixel size of the background
  final int unlockedThrough; // last unlocked level index (1-based)
  final double nodeRadius; // to trim path so it doesn't poke out of nodes

  // Optional control-point offsets per segment for fine-tuning curve bends.
  // Length should be anchors.length - 1, or empty for auto curves.
  final List<Offset> controlOffsets;

  TrailPainter({
    required this.anchors,
    required this.canvasSize,
    required this.unlockedThrough,
    this.nodeRadius = 28,
    this.controlOffsets = const [],
  });

  static const _activeGreen = Color(0xFF7BC47F);
  static const _locked = Color(0xFF9CA8A0);

  @override
  void paint(Canvas canvas, Size size) {
    final pts = anchors
        .map((a) => Offset(a.dx * size.width, a.dy * size.height))
        .toList();

    for (var i = 0; i < pts.length - 1; i++) {
      final p1 = pts[i];
      final p2 = pts[i + 1];

      // Default control point = midpoint nudged perpendicular for a gentle S-curve.
      final mid = Offset((p1.dx + p2.dx) / 2, (p1.dy + p2.dy) / 2);
      final dx = p2.dx - p1.dx;
      final dy = p2.dy - p1.dy;
      final perp = Offset(-dy, dx);
      final len = perp.distance == 0 ? 1 : perp.distance;
      final auto = mid + Offset(perp.dx / len, perp.dy / len) * 24;

      final ctrl = (i < controlOffsets.length) ? mid + controlOffsets[i] : auto;

      // Trim endpoints so the path stops at the node edge, not its center.
      final start = _trim(p1, ctrl, nodeRadius);
      final end = _trim(p2, ctrl, nodeRadius);

      final unlocked = (i + 1) < unlockedThrough;
      final isCurrent =
          (i + 1) == unlockedThrough - 1 || (i + 1) == unlockedThrough;

      _drawSegment(
        canvas,
        start,
        ctrl,
        end,
        unlocked: unlocked,
        current: isCurrent,
      );
    }
  }

  Offset _trim(Offset from, Offset toward, double r) {
    final v = toward - from;
    final d = v.distance;
    if (d == 0) return from;
    return from + v * (r / d);
  }

  void _drawSegment(
    Canvas canvas,
    Offset a,
    Offset c,
    Offset b, {
    required bool unlocked,
    required bool current,
  }) {
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..quadraticBezierTo(c.dx, c.dy, b.dx, b.dy);

    // Soft outer glow
    final glow = Paint()
      ..color = (unlocked ? _activeGreen : _locked).withValues(alpha: 0.25)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawPath(path, glow);

    // Main stroke
    final stroke = Paint()
      ..color = unlocked ? _activeGreen : _locked.withValues(alpha: 0.55)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    if (unlocked) {
      canvas.drawPath(path, stroke);
    } else {
      _drawDashed(canvas, path, stroke, dash: 10, gap: 8);
    }

    // Inner highlight
    final inner = Paint()
      ..color = Colors.white.withValues(alpha: unlocked ? 0.55 : 0.25)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, inner);
  }

  void _drawDashed(
    Canvas canvas,
    Path path,
    Paint paint, {
    double dash = 10,
    double gap = 6,
  }) {
    for (final metric in path.computeMetrics()) {
      double dist = 0;
      while (dist < metric.length) {
        final next = (dist + dash).clamp(0, metric.length).toDouble();
        canvas.drawPath(metric.extractPath(dist, next), paint);
        dist = next + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant TrailPainter old) =>
      old.anchors != anchors ||
      old.unlockedThrough != unlockedThrough ||
      old.canvasSize != canvasSize;
}

class _WindingTrailPainter extends CustomPainter {
  _WindingTrailPainter(this.points);

  final List<Offset> points;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) {
      return;
    }

    final Paint shadowPaint = Paint()
      ..color = const Color(0x33000000)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint pathPaint = Paint()
      ..color = const Color(0xFFB6E8A3)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint edgePaint = Paint()
      ..color = const Color(0xFF4A8E4E)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Path path = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final Offset previous = points[i - 1];
      final Offset current = points[i];
      final double midY = (previous.dy + current.dy) / 2;
      path.cubicTo(previous.dx, midY, current.dx, midY, current.dx, current.dy);
    }

    canvas.drawPath(path.shift(const Offset(0, 2)), shadowPaint);
    canvas.drawPath(path, pathPaint);
    canvas.drawPath(path, edgePaint);
  }

  @override
  bool shouldRepaint(covariant _WindingTrailPainter oldDelegate) {
    return oldDelegate.points != points;
  }
}
