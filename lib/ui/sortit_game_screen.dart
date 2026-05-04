import 'dart:async';

import 'package:flutter/material.dart';

import '../data/level_theme.dart';
import 'sortit_theme.dart';

/// Visual shell for the SortIt Out gameplay screen.
/// This keeps visual styling isolated from gameplay logic.
class SortItGameScreen extends StatelessWidget {
  const SortItGameScreen({
    super.key,
    required this.theme,
    this.score = 0,
    this.resolved = 0,
    this.wrong = 0,
    this.pile = 0,
    this.contamination = 0,
    this.contaminationThreshold = 100,
    this.maxPileUps = 0,
    this.spawnCount = 0,
    this.spawnMax = 12,
    this.levelLabel = 'Level 1 · House',
    this.spawnChildren = const <Widget>[],
    this.bins,
    this.onBio,
    this.onRecycle,
    this.onResidual,
    this.onHazard,
    this.onBack,
    this.onPause,
  });

  final LevelTheme theme;
  final int score;
  final int resolved;
  final int wrong;
  final int pile;
  final int maxPileUps;
  final double contamination;
  final double contaminationThreshold;
  final int spawnCount;
  final int spawnMax;
  final String levelLabel;
  final List<Widget> spawnChildren;

  /// Optional custom bins row (for DragTarget integration).
  final Widget? bins;

  final VoidCallback? onBio;
  final VoidCallback? onRecycle;
  final VoidCallback? onResidual;
  final VoidCallback? onHazard;
  final VoidCallback? onBack;
  final VoidCallback? onPause;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: SortItTheme.gradBackground),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              _AppBar(
                theme: theme,
                label: levelLabel,
                onBack: onBack,
                onPause: onPause,
              ),
              const SizedBox(height: 16),
              _ScoreCard(
                theme: theme,
                score: score,
                resolved: resolved,
                wrong: wrong,
                pile: pile,
                maxPileUps: maxPileUps,
              ),
              const SizedBox(height: 12),
              _ContaminationBar(
                theme: theme,
                value: contamination,
                threshold: contaminationThreshold,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _SpawnArea(
                  theme: theme,
                  count: spawnCount,
                  max: spawnMax,
                  children: spawnChildren,
                ),
              ),
              const SizedBox(height: 12),
              bins ??
                  _BinsRow(
                    onBio: onBio,
                    onRecycle: onRecycle,
                    onResidual: onResidual,
                    onHazard: onHazard,
                  ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar({
    required this.theme,
    required this.label,
    this.onBack,
    this.onPause,
  });

  final LevelTheme theme;
  final String label;
  final VoidCallback? onBack;
  final VoidCallback? onPause;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(gradient: theme.headerGradient),
      child: Row(
        children: <Widget>[
          _CircleButton(
            icon: Icons.arrow_back,
            onTap: onBack ?? () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const Text(
                  'SortIt Out',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          _CircleButton(icon: Icons.pause, onTap: onPause ?? () {}),
        ],
      ),
    );
  }
}

class _CircleButton extends StatefulWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_CircleButton> createState() => _CircleButtonState();
}

class _CircleButtonState extends State<_CircleButton> {
  bool _pressed = false;

  void _setPressed(bool pressed) {
    setState(() {
      _pressed = pressed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) {
        _setPressed(false);
        widget.onTap();
      },
      onTapCancel: () => _setPressed(false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 90),
        scale: _pressed ? 0.88 : 1.0,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(255, 255, 255, 0.18),
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: const Color.fromRGBO(0, 0, 0, 0.12),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(widget.icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({
    required this.theme,
    required this.score,
    required this.resolved,
    required this.wrong,
    required this.pile,
    required this.maxPileUps,
  });

  final LevelTheme theme;
  final int score;
  final int resolved;
  final int wrong;
  final int pile;
  final int maxPileUps;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: SortItTheme.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: SortItTheme.shadowSoft,
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: theme.headerGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.emoji_events,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'SCORE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: SortItTheme.muted,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  '$score',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: theme.accentColor,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
          _Chip(label: 'RESOLVED', value: '$resolved'),
          const SizedBox(width: 6),
          _Chip(label: 'WRONG', value: '$wrong'),
          const SizedBox(width: 6),
          _Chip(label: 'PILE', value: maxPileUps > 0 ? '$pile / $maxPileUps' : '$pile'),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: SortItTheme.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: SortItTheme.shadowCard,
      ),
      child: Column(
        children: <Widget>[
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.bold,
              color: SortItTheme.muted,
              letterSpacing: 1,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: SortItTheme.foreground,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContaminationBar extends StatelessWidget {
  const _ContaminationBar({
    required this.theme,
    required this.value,
    required this.threshold,
  });

  final LevelTheme theme;
  final double value;
  final double threshold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Text(
                'CONTAMINATION',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: SortItTheme.muted,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                '${value.toStringAsFixed(0)}% / 100%',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: value >= threshold ? Colors.redAccent : SortItTheme.foreground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (value / 100).clamp(0, 1),
              minHeight: 8,
              backgroundColor: SortItTheme.border,
              valueColor: AlwaysStoppedAnimation<Color>(
                value >= threshold ? Colors.redAccent : theme.accentColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpawnArea extends StatefulWidget {
  const _SpawnArea({
    required this.theme,
    required this.count,
    required this.max,
    required this.children,
  });

  final LevelTheme theme;
  final int count;
  final int max;
  final List<Widget> children;

  @override
  State<_SpawnArea> createState() => _SpawnAreaState();
}

class _SpawnAreaState extends State<_SpawnArea> {
  bool _showDragHint = true;
  Timer? _hintTimer;

  @override
  void initState() {
    super.initState();
    _hintTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _showDragHint = false);
      }
    });
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          gradient: widget.theme.spawnGradient,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: SortItTheme.primary.withValues(alpha: 0.15),
            width: 2,
          ),
          boxShadow: SortItTheme.shadowCard,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: Image.asset(
                  widget.theme.backgroundImageAsset,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[
                        Colors.white.withValues(alpha: 0.14),
                        Colors.white.withValues(alpha: 0.04),
                      ],
                    ),
                  ),
                ),
              ),
              if (widget.theme.id == 'scienceLab')
                Positioned.fill(
                  child: IgnorePointer(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: FractionallySizedBox(
                        widthFactor: 0.62,
                        heightFactor: 0.24,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment(-0.85, -0.85),
                              radius: 1.32,
                              colors: <Color>[
                                Color(0xE6FFFFFF),
                                Color(0xB8FFFFFF),
                                Color(0x45FFFFFF),
                                Color(0x00FFFFFF),
                              ],
                              stops: <double>[
                                0.0,
                                0.18,
                                0.52,
                                1.0,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 12,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: widget.theme.accentColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Spawn Area',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.2,
                            color: widget.theme.id == 'scienceLab'
                                ? const Color(0xFF083344)
                                : const Color(0xFF1A1A1A),
                            shadows: const [
                              Shadow(
                                color: Color(0x99FFFFFF),
                                offset: Offset(0, 1),
                                blurRadius: 1,
                              ),
                              Shadow(
                                color: Color(0x33000000),
                                offset: Offset(0, 0),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: SortItTheme.card,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${widget.count} / ${widget.max}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: widget.theme.accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ...widget.children,
              Positioned(
                bottom: 12,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedOpacity(
                    opacity: _showDragHint ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: SortItTheme.card.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Drag to the right bin ↓',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: SortItTheme.muted,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BinsRow extends StatelessWidget {
  const _BinsRow({this.onBio, this.onRecycle, this.onResidual, this.onHazard});

  final VoidCallback? onBio;
  final VoidCallback? onRecycle;
  final VoidCallback? onResidual;
  final VoidCallback? onHazard;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: <Widget>[
          Expanded(
            child: BinTile(
              label: 'Bio',
              icon: Icons.eco,
              color: SortItTheme.binBio,
              onTap: onBio,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: BinTile(
              label: 'Recycle',
              icon: Icons.recycling,
              color: SortItTheme.binRecycle,
              onTap: onRecycle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: BinTile(
              label: 'Residual',
              icon: Icons.delete,
              color: SortItTheme.binResidual,
              onTap: onResidual,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: BinTile(
              label: 'Hazard',
              icon: Icons.warning_amber,
              color: SortItTheme.binHazard,
              onTap: onHazard,
            ),
          ),
        ],
      ),
    );
  }
}

/// Public visual bin tile so game logic can wrap it with DragTarget.
class BinTile extends StatelessWidget {
  const BinTile({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: SortItTheme.gradBin(color),
          borderRadius: BorderRadius.circular(20),
          boxShadow: SortItTheme.shadowBin,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
