import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../data/item_pools.dart';
import '../../data/level_theme.dart';
import '../../data/star_rating.dart';
import '../../models/bin_type.dart';
import '../../models/level.dart';
import '../../models/level_result.dart';
import '../../models/game_screen_result.dart';
import '../../models/waste_item.dart';
import '../../ui/sortit_game_screen.dart';
import '../../ui/sortit_theme.dart';
import '../../utils/audio_manager.dart';
import '../../widgets/paused_overlay.dart';
import '../../widgets/level_cleared_overlay.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({required this.level, super.key});

  final Level level;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Random _random = Random();
  final List<_ActiveWasteItem> _activeItems = <_ActiveWasteItem>[];
  String? _lastSpawnedImagePath;

  late final Level _currentLevel;
  Timer? _spawnTimer;
  Timer? _motionTimer;

  int _score = 0;
  int _correctSorted = 0;
  int _wrongSorted = 0;
  int _pileUps = 0;
  int _spawnedCount = 0;
  int _resolvedCount = 0;
  double _contamination = 0;

  bool _isPaused = false;
  bool _isShowingFeedback = false;
  bool _isShowingConfirmDialog = false;
  bool _levelFinished = false;
  String? _hoveredSpawnItemId;

  bool get _isGameBlocked =>
      _isPaused ||
      _isShowingFeedback ||
      _isShowingConfirmDialog ||
      _levelFinished;

  int get _allowedWrongCount {
    final int level = _currentLevel.levelNumber.clamp(1, 15);
    if (level >= 13) {
      return 2;
    }
    if (level >= 9) {
      return 3;
    }
    if (level >= 5) {
      return 3;
    }
    return 4;
  }

  double get _wrongDamage => 100 / _allowedWrongCount;

  double get _failThreshold => 100;

  double get _contaminationPercent => _contamination;

  @override
  void initState() {
    super.initState();
    _currentLevel = widget.level;
    debugPrint('GameScreen: initState for level ${_currentLevel.levelNumber}');
    AudioManager().initialize();
    _startGameLoop();
  }

  @override
  void dispose() {
    _spawnTimer?.cancel();
    _motionTimer?.cancel();
    super.dispose();
  }

  void _startGameLoop() {
    _spawnTimer = Timer.periodic(_currentLevel.spawnRate, (_) {
      if (_isGameBlocked) {
        return;
      }

      if (_spawnedCount >= _currentLevel.targetItemsToSort) {
        _checkForLevelCompletion();
        return;
      }

      if (_activeItems.length > _currentLevel.maxActiveItems) {
        return;
      }
      _spawnWasteItem();
    });

    _motionTimer = Timer.periodic(const Duration(milliseconds: 280), (_) {
      if (_isGameBlocked || _activeItems.isEmpty) {
        return;
      }
      _moveItemsDownward();
    });
  }

  void _spawnWasteItem() {
    final _SpawnCandidate? candidate = _pickSpawnCandidate();
    if (candidate == null) {
      return;
    }
    final double spawnX = _pickSpawnX();

    setState(() {
      _spawnedCount += 1;
      final String uniqueId =
          '${DateTime.now().microsecondsSinceEpoch}_${_random.nextInt(100000)}';
      _lastSpawnedImagePath = candidate.imagePath;
      _activeItems.add(
        _ActiveWasteItem(
          id: uniqueId,
          wasteItem: candidate.wasteItem,
          imagePath: candidate.imagePath,
          displayLabel: candidate.displayLabel,
          x: spawnX,
          y: 0,
          speed: 0.015 + _random.nextDouble() * 0.018,
          drift: 0,
        ),
      );
    });
    AudioManager().playSpawnSound();
  }

  _SpawnCandidate? _pickSpawnCandidate() {
    final List<WasteItem> pool = _currentLevel.allowedWasteItems;
    if (pool.isEmpty) {
      return null;
    }

    final Set<String> activeImagePaths = _activeItems
        .map((item) => item.imagePath)
        .toSet();

    for (int attempt = 0; attempt < 40; attempt++) {
      final WasteItem initialWasteItem = pool[_random.nextInt(pool.length)];
      String imagePath = ItemPools.getRandomImagePath(
        initialWasteItem,
        levelNumber: _currentLevel.levelNumber,
      );
      WasteItem wasteItem = initialWasteItem;
      // --- Robust image-to-item fix ---
      // Always use the global imagePathToWasteItem map for the selected imagePath
      wasteItem = ItemPools.imagePathToWasteItem[imagePath] ?? initialWasteItem;
      final String displayLabel = ItemPools.getDisplayNameForImagePath(
        imagePath,
        fallbackName: wasteItem.name,
      );
      final _SpawnCandidate candidate = _SpawnCandidate(
        wasteItem: wasteItem,
        imagePath: imagePath,
        displayLabel: displayLabel,
      );

      if (imagePath == _lastSpawnedImagePath) {
        continue;
      }

      if (activeImagePaths.contains(imagePath)) {
        continue;
      }

      return candidate;
    }

    // Skip this tick if we cannot find a unique image candidate.
    return null;
  }

  double _pickSpawnX() {
    const double minX = 0.06;
    const double maxX = 0.94;
    const double minGap = 0.16;
    const double topRegion = 0.35;

    final List<_ActiveWasteItem> nearbyItems = _activeItems
        .where((item) => item.y < topRegion)
        .toList();

    if (nearbyItems.isEmpty) {
      return minX + (_random.nextDouble() * (maxX - minX));
    }

    for (int attempt = 0; attempt < 24; attempt++) {
      final double candidateX = minX + (_random.nextDouble() * (maxX - minX));
      final bool hasOverlap = nearbyItems.any(
        (item) => (item.x - candidateX).abs() < minGap,
      );
      if (!hasOverlap) {
        return candidateX;
      }
    }

    // Deterministic fallback: choose the widest lane among fixed spawn lanes.
    const List<double> laneCandidates = <double>[0.08, 0.22, 0.36, 0.50, 0.64, 0.78, 0.92];
    double bestLane = laneCandidates.first;
    double bestDistance = -1;
    for (final double lane in laneCandidates) {
      double nearestDistance = 1;
      for (final _ActiveWasteItem item in nearbyItems) {
        nearestDistance = min(nearestDistance, (item.x - lane).abs());
      }
      if (nearestDistance > bestDistance) {
        bestDistance = nearestDistance;
        bestLane = lane;
      }
    }
    return bestLane;
  }

  void _moveItemsDownward() {
    int overflowedThisTick = 0;

    setState(() {
      for (final _ActiveWasteItem item in _activeItems) {
        item.y += item.speed;
      }

      _activeItems.removeWhere((item) {
        final bool overflow = item.y > 0.9;
        if (overflow) {
          overflowedThisTick += 1;
        }
        return overflow;
      });

      if (overflowedThisTick > 0) {
        _pileUps += overflowedThisTick;
        _wrongSorted += overflowedThisTick;
        _resolvedCount += overflowedThisTick;
        _contamination = (_contamination + (_wrongDamage * overflowedThisTick)).clamp(0, 100);
      }
    });

    if (overflowedThisTick > 0 && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Items piled up: +$overflowedThisTick contamination.'),
          duration: Duration(milliseconds: 900),
        ),
      );
    }

    _checkFailState();
    _checkForLevelCompletion();
  }

  Future<void> _handleDrop(_ActiveWasteItem item, BinType targetBin) async {
    if (_levelFinished) {
      return;
    }

    setState(() {
      _activeItems.removeWhere((active) => active.id == item.id);
      _resolvedCount += 1;
    });

    if (item.wasteItem.correctBinType == targetBin) {
      setState(() {
        _correctSorted += 1;
        _score += 10;
      });
      AudioManager().playCorrectSort();
      _checkForLevelCompletion();
      return;
    }

    setState(() {
      _wrongSorted += 1;
      _score = (_score - 2).clamp(0, 1 << 31).toInt();
      _contamination = (_contamination + _wrongDamage).clamp(0, 100);
    });

    AudioManager().playWrongSort();
    await _showEducationalFeedback(item.wasteItem, item.displayLabel);
    _checkFailState();
    _checkForLevelCompletion();
  }

  Future<void> _showEducationalFeedback(WasteItem wasteItem, String displayLabel) async {
    if (!mounted) {
      return;
    }

    setState(() {
      _isShowingFeedback = true;
    });

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return _EducationalFeedbackDialog(wasteItem: wasteItem, displayLabel: displayLabel);
      },
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isShowingFeedback = false;
    });
  }

  void _checkFailState() {
    if (_levelFinished) {
      return;
    }

    final bool exceededContamination =
        _contamination >= _failThreshold;
    final bool exceededPileUps = _pileUps > _currentLevel.maxPileUps;

    if (exceededContamination || exceededPileUps) {
      _finishLevel(didWin: false);
    }
  }

  void _checkForLevelCompletion() {
    if (_levelFinished) {
      return;
    }

    final bool allSpawned = _spawnedCount >= _currentLevel.targetItemsToSort;
    final bool noActiveItems = _activeItems.isEmpty;

    if (!allSpawned || !noActiveItems) {
      return;
    }

    final bool didWin =
        _contamination < _failThreshold &&
        _pileUps <= _currentLevel.maxPileUps;
    _finishLevel(didWin: didWin);
  }

  Future<void> _finishLevel({required bool didWin}) async {
    if (_levelFinished || !mounted) {
      return;
    }

    _levelFinished = true;
    if (didWin) {
      AudioManager().playLevelComplete();
    } else {
      AudioManager().playGameOver();
    }
    _isPaused = true;
    _spawnTimer?.cancel();
    _motionTimer?.cancel();

    final LevelResult result = LevelResult(
      levelNumber: _currentLevel.levelNumber,
      didWin: didWin,
      correctSorted: _correctSorted,
      wrongSorted: _wrongSorted,
      pileUps: _pileUps,
      contaminationPercent: _contaminationPercent,
      score: _score,
    );

    final int stars = StarRating.calculateFromResult(result);

    GameResultAction? action;
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      barrierDismissible: false,
      builder: (context) {
        return LevelClearedOverlay(
          stars: stars,
          score: result.score,
          correctSorted: result.correctSorted,
          wrongSorted: result.wrongSorted,
          pileUps: result.pileUps,
          contamination: result.contaminationPercent,
          onBackToMap: () {
            action = GameResultAction.map;
            Navigator.pop(context);
          },
          onNextLevel: didWin
              ? () {
                  action = GameResultAction.next;
                  Navigator.pop(context);
                }
              : null,
          onRestart: !didWin
              ? () {
                  Navigator.pop(context);
                  _restartLevel();
                }
              : null,
          didWin: didWin,
        );
      },
    );
    // Stop level complete audio after modal is closed
    await AudioManager().stopAll();

    if (!mounted) {
      return;
    }

    if (!_levelFinished) {
      return; // Restart was selected
    }

    Navigator.of(context).pop(
      GameScreenResult(result: result, action: action ?? GameResultAction.map),
    );
  }

  Future<void> _confirmQuit() async {
    if (_levelFinished) {
      Navigator.of(context).pop();
      return;
    }

    setState(() {
      _isShowingConfirmDialog = true;
    });

    final bool? shouldQuit = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF5F4E8),
          title: Row(
            children: const [
              Icon(Icons.exit_to_app, color: Color(0xFF3E7A4E)),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Exit Level?',
                  style: TextStyle(
                    color: Color(0xFF3E7A4E),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: const Text(
            'Your progress in this game will not be saved. Are you sure you want to quit?',
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF4E4A43),
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFF3E7A4E), width: 1),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF3E7A4E),
                foregroundColor: Colors.white,
              ),
              child: const Text('Quit'),
            ),
          ],
        );
      },
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isShowingConfirmDialog = false;
    });

    if (shouldQuit == true) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _togglePause() async {
    if (_levelFinished || _isPaused) {
      return;
    }

    setState(() {
      _isPaused = true;
    });

    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      barrierDismissible: false,
      builder: (_) => PausedOverlay(
        score: _score,
        resolved: _resolvedCount,
        wrong: _wrongSorted,
        onResume: () => Navigator.of(context).pop(),
        onRestart: () {
          Navigator.of(context).pop();
          _restartLevel();
        },
        onQuit: () {
          Navigator.of(context).pop();
          _confirmQuit();
        },
      ),
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isPaused = false;
    });
  }

  void _restartLevel() {
    _spawnTimer?.cancel();
    _motionTimer?.cancel();

    setState(() {
      _score = 0;
      _correctSorted = 0;
      _wrongSorted = 0;
      _pileUps = 0;
      _spawnedCount = 0;
      _resolvedCount = 0;
      _contamination = 0;
      _activeItems.clear();
      _isPaused = false;
      _isShowingFeedback = false;
      _isShowingConfirmDialog = false;
      _levelFinished = false;
      _hoveredSpawnItemId = null;
      _lastSpawnedImagePath = null;
    });

    _startGameLoop();
  }

  List<Widget> _buildSpawnChildren() {
    final List<_ActiveWasteItem> spawnItems = List<_ActiveWasteItem>.from(
      _activeItems,
    );
    if (_hoveredSpawnItemId != null) {
      final int hoveredIndex = spawnItems.indexWhere(
        (item) => item.id == _hoveredSpawnItemId,
      );
      if (hoveredIndex != -1) {
        final _ActiveWasteItem hovered = spawnItems.removeAt(hoveredIndex);
        spawnItems.add(hovered);
      }
    }

    return spawnItems.map((activeItem) {
      final double x = activeItem.x.clamp(0.02, 0.96);
      final double y = activeItem.y.clamp(0.0, 0.88);

      return Positioned.fill(
        key: ValueKey<String>(activeItem.id),
        child: Align(
          alignment: Alignment((x * 2) - 1, (y * 2) - 1),
          child: Transform.translate(
            offset: const Offset(0, 26),
            child: _WasteItemWidget(activeItem: activeItem),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildBinTargets() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: BinType.values.map((BinType binType) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: DragTarget<_ActiveWasteItem>(
                onWillAcceptWithDetails: (_) => true,
                onAcceptWithDetails: (details) {
                  _handleDrop(details.data, binType);
                },
                builder: (context, candidateItems, _) {
                  final bool isHighlighted = candidateItems.isNotEmpty;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 120),
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isHighlighted
                            ? const Color(0xFFFFD54F)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: BinTile(
                      label: _binShortLabel(binType),
                      icon: _binIcon(binType),
                      color: _binColor(binType),
                    ),
                  );
                },
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  IconData _binIcon(BinType binType) {
    switch (binType) {
      case BinType.biodegradable:
        return Icons.eco;
      case BinType.recyclable:
        return Icons.recycling;
      case BinType.residual:
        return Icons.delete;
      case BinType.hazardous:
        return Icons.warning_amber;
    }
  }

  Color _binColor(BinType binType) {
    switch (binType) {
      case BinType.biodegradable:
        return SortItTheme.binBio;
      case BinType.recyclable:
        return SortItTheme.binRecycle;
      case BinType.residual:
        return SortItTheme.binResidual;
      case BinType.hazardous:
        return SortItTheme.binHazard;
    }
  }

  String _binShortLabel(BinType binType) {
    switch (binType) {
      case BinType.biodegradable:
        return 'Bio';
      case BinType.recyclable:
        return 'Recycle';
      case BinType.residual:
        return 'Residual';
      case BinType.hazardous:
        return 'Hazard';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SortItGameScreen(
          theme: LevelTheme.forLevel(_currentLevel.levelNumber),
          score: _score,
          resolved: _resolvedCount,
          wrong: _wrongSorted,
          pile: _pileUps,
          maxPileUps: _currentLevel.maxPileUps,
          contamination: _contaminationPercent,
          contaminationThreshold: _failThreshold,
          spawnCount: _spawnedCount,
          spawnMax: _currentLevel.targetItemsToSort,
          levelLabel:
              'Level ${_currentLevel.levelNumber} · ${_currentLevel.locationName}',
          spawnChildren: _buildSpawnChildren(),
          bins: _buildBinTargets(),
          onBack: _confirmQuit,
          onPause: _togglePause,
        ),
      ],
    );
  }
}

class _WasteItemWidget extends StatefulWidget {
  const _WasteItemWidget({required this.activeItem});

  final _ActiveWasteItem activeItem;

  @override
  State<_WasteItemWidget> createState() => _WasteItemWidgetState();
}

class _WasteItemWidgetState extends State<_WasteItemWidget> {
  @override
  Widget build(BuildContext context) {
    const double itemImageSize = 72;
    Widget itemContent = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: itemImageSize,
          height: itemImageSize,
          child: Center(
            child: Image.asset(
              widget.activeItem.imagePath,
              width: itemImageSize,
              height: itemImageSize,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.medium,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          widget.activeItem.displayLabel,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF1A1A1A),
            fontWeight: FontWeight.w700,
            shadows: [
              Shadow(
                color: Color(0xFFFFFFFF),
                offset: Offset(0, 0),
                blurRadius: 3,
              ),
              Shadow(
                color: Color(0xFFFFFFFF),
                offset: Offset(1, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
      ],
    );
    return Draggable<_ActiveWasteItem>(
      key: ValueKey<String>('drag_${widget.activeItem.id}'),
      data: widget.activeItem,
      feedback: Material(color: Colors.transparent, child: itemContent),
      childWhenDragging: const SizedBox.shrink(),
      child: itemContent,
    );
  }
}

class _EducationalFeedbackDialog extends StatefulWidget {
  const _EducationalFeedbackDialog({
    required this.wasteItem,
    required this.displayLabel,
  });

  final WasteItem wasteItem;
  final String displayLabel;

  @override
  State<_EducationalFeedbackDialog> createState() =>
      _EducationalFeedbackDialogState();
}

class _EducationalFeedbackDialogState extends State<_EducationalFeedbackDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;

  String _correctBinLabel(BinType binType) {
    switch (binType) {
      case BinType.biodegradable:
        return 'Bio';
      case BinType.recyclable:
        return 'Recycle';
      case BinType.residual:
        return 'Residual';
      case BinType.hazardous:
        return 'Hazard';
    }
  }

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    // Trigger shake animation when dialog appears
    _shakeController.forward().then((_) {
      _shakeController.reset();
      _shakeController.forward();
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shakeController,
      builder: (context, child) {
        final double shake = sin(_shakeController.value * pi * 5) * 5;
        return Transform.translate(offset: Offset(shake, 0), child: child);
      },
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: AlertDialog(
          backgroundColor: SortItTheme.card,
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          title: Row(
            children: [
              Icon(Icons.error_outline, color: SortItTheme.binHazard, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Oops! ${widget.displayLabel}',
                  style: TextStyle(
                    color: SortItTheme.binHazard,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            'Correct bin: ${_correctBinLabel(widget.wasteItem.correctBinType)}\n\n${widget.wasteItem.educationalFact}',
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: SortItTheme.foreground,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
              color: SortItTheme.binHazard.withValues(alpha: 0.32),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

class _ActiveWasteItem {
  _ActiveWasteItem({
    required this.id,
    required this.wasteItem,
    required this.imagePath,
    required this.displayLabel,
    required this.x,
    required this.y,
    required this.speed,
    required this.drift,
  });

  final String id;
  final WasteItem wasteItem;
  final String imagePath;
  final String displayLabel;
  double x;
  double y;
  final double speed;
  final double drift;
}

class _SpawnCandidate {
  const _SpawnCandidate({
    required this.wasteItem,
    required this.imagePath,
    required this.displayLabel,
  });

  final WasteItem wasteItem;
  final String imagePath;
  final String displayLabel;
}
