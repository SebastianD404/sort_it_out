import 'dart:ui';
import 'package:flutter/material.dart';

import '../utils/audio_manager.dart';

class LevelClearedOverlay extends StatefulWidget {
  final int stars;
  final int score;
  final int correctSorted;
  final int wrongSorted;
  final int pileUps;
  final double contamination;
  final VoidCallback onBackToMap;
  final VoidCallback? onNextLevel;
  final VoidCallback? onRestart;
  final bool didWin;

  const LevelClearedOverlay({
    super.key,
    required this.stars,
    required this.score,
    required this.correctSorted,
    required this.wrongSorted,
    required this.pileUps,
    required this.contamination,
    required this.onBackToMap,
    this.onNextLevel,
    this.onRestart,
    required this.didWin,
  });

  @override
  State<LevelClearedOverlay> createState() => _LevelClearedOverlayState();
}

class _LevelClearedOverlayState extends State<LevelClearedOverlay>
    with TickerProviderStateMixin {
  static const _deepGreen = Color(0xFF2E5D3A);
  static const _midGreen = Color(0xFF4A8B5C);
  static const _softGreen = Color(0xFFCFE3D2);
  static const _cream = Color(0xFFF5F1E4);
  static const _gold = Color(0xFFE8B547);
  static const _goldDark = Color(0xFFB8861F);
  static const _muted = Color(0xFF6B7B6E);

  late final AnimationController _entry;
  late final Animation<double> _scale;
  late final List<Animation<double>> _starAnims;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _scale = CurvedAnimation(
      parent: _entry,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
    );
    _starAnims = List.generate(3, (i) {
      final start = 0.35 + (i * 0.18);
      return CurvedAnimation(
        parent: _entry,
        curve: Interval(
          start,
          (start + 0.25).clamp(0.0, 1.0),
          curve: Curves.elasticOut,
        ),
      );
    });
    _entry.forward();
  }

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    // Cap modal height so it never overflows the screen (accounts for safe areas).
    final maxHeight =
        media.size.height -
        media.padding.top -
        media.padding.bottom -
        48; // breathing room top+bottom
    final isCompact = media.size.height < 700;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: ScaleTransition(
          scale: _scale,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight, maxWidth: 330),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _deepGreen.withValues(alpha: (0.35).toDouble()),
                    blurRadius: 40,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _header(isCompact),
                    Flexible(
                      child: SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: _statsCard(isCompact),
                      ),
                    ),
                    _actions(isCompact),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(bool compact) {
    final badgeSize = compact ? 54.0 : 64.0;
    final iconSize = compact ? 30.0 : 34.0;
    final titleSize = compact ? 20.0 : 22.0;

    final bool failed = !widget.didWin;
    // Muddy green for failed background
    final Color bgColor = failed ? const Color(0xFF7A8B6F) : _midGreen;
    final Color borderColor = failed
        ? const Color(0xFF5D6B57).withValues(alpha: 0.7)
        : _cream.withValues(alpha: 0.35);
    // Muted brown/green for icon
    final Color iconColor = failed ? const Color(0xFFB0A16B) : _gold;
    // Use warning icon for failed state, check for success
    final IconData iconData = failed
        ? Icons.warning_rounded
        : Icons.check_circle_rounded;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        18,
        compact ? 14 : 18,
        18,
        compact ? 12 : 16,
      ),
      decoration: BoxDecoration(
        gradient: failed
            ? null
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_midGreen, _deepGreen],
              ),
        color: failed ? bgColor : null,
      ),
      child: Column(
        children: [
          Container(
            width: badgeSize,
            height: badgeSize,
            decoration: BoxDecoration(
              color: failed
                  ? const Color(0xFFB7C2A1).withValues(alpha: 0.22)
                  : _cream.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(color: borderColor, width: 2),
              boxShadow: failed
                  ? [
                      BoxShadow(
                        color: const Color(0xFF5D6B57).withValues(alpha: 0.18),
                        blurRadius: 16,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Icon(iconData, color: iconColor, size: iconSize),
          ),
          SizedBox(height: compact ? 10 : 12),
          Text(
            widget.didWin ? 'Level Cleared' : 'Level Failed',
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: _cream,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _subtitleForStars(widget.stars, failed: failed),
            style: TextStyle(
              fontSize: 12,
              color: _cream.withValues(alpha: (0.8).toDouble()),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: compact ? 12 : 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) {
              final earned = i < widget.stars;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ScaleTransition(
                  scale: _starAnims[i],
                  child: _Star(filled: earned, size: compact ? 38 : 44),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  String _subtitleForStars(int s, {bool failed = false}) {
    if (failed) {
      return 'Try again! You can do it!';
    }
    switch (s) {
      case 3:
        return 'Outstanding! A perfect run!';
      case 2:
        return 'Great job — almost perfect!';
      case 1:
        return 'Nice work — keep going!';
      default:
        return '';
    }
  }

  Widget _statsCard(bool compact) {
    final rowPad = compact ? 7.0 : 9.0;
    return Container(
      width: double.infinity,
      color: _cream,
        padding: EdgeInsets.fromLTRB(16, compact ? 12 : 16, 16, 4),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
                vertical: compact ? 9 : 11,
                horizontal: 12,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _softGreen.withValues(alpha: (0.6).toDouble()),
                  _softGreen.withValues(alpha: (0.25).toDouble()),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _deepGreen.withValues(alpha: (0.12).toDouble()),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: _deepGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.scoreboard_rounded, color: _cream, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Final Score',
                        style: TextStyle(
                          fontSize: 11,
                          color: _muted,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        '${widget.score}',
                        style: TextStyle(
                            fontSize: compact ? 20 : 22,
                          fontWeight: FontWeight.w800,
                          color: _deepGreen,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
            SizedBox(height: compact ? 6 : 10),
          _statRow(
            Icons.check_circle_rounded,
            'Correct sorted',
            '${widget.correctSorted}',
            _midGreen,
            rowPad,
          ),
          _divider(),
          _statRow(
            Icons.cancel_rounded,
            'Wrong sorted',
            '${widget.wrongSorted}',
            const Color(0xFFC0533A),
            rowPad,
          ),
          _divider(),
          _statRow(
            Icons.layers_rounded,
            'Pile-ups',
            '${widget.pileUps}',
            _goldDark,
            rowPad,
          ),
          _divider(),
          _statRow(
            Icons.warning_amber_rounded,
            'Contamination',
            '${widget.contamination.toStringAsFixed(1)}%',
            _goldDark,
            rowPad,
          ),
        ],
      ),
    );
  }

  Widget _statRow(
    IconData icon,
    String label,
    String value,
    Color color,
    double pad,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: pad, horizontal: 2),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color.withValues(alpha: (0.12).toDouble()),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                color: _deepGreen,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
                fontSize: 13,
              color: _deepGreen,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
    height: 1,
    color: _deepGreen.withValues(alpha: (0.06).toDouble()),
  );

  Widget _actions(bool compact) {
    final hasNext = widget.onNextLevel != null;
    final hasRestart = widget.onRestart != null && !widget.didWin;
    final primaryH = compact ? 48.0 : 52.0;
    final secondaryH = compact ? 42.0 : 46.0;

    return Container(
      width: double.infinity,
      color: _cream,
        padding: EdgeInsets.fromLTRB(16, compact ? 8 : 12, 16, compact ? 10 : 14),
      child: Column(
        children: [
          if (hasNext) ...[
            SizedBox(
              width: double.infinity,
              height: primaryH,
              child: ElevatedButton.icon(
                onPressed: () {
                  AudioManager().playUIClick();
                  widget.onNextLevel?.call();
                },
                icon: const Icon(Icons.arrow_forward_rounded, size: 20),
                label: const Text(
                  'Next Level',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _deepGreen,
                  foregroundColor: _cream,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: secondaryH,
              child: OutlinedButton.icon(
                onPressed: widget.onBackToMap,
                icon: const Icon(
                  Icons.map_rounded,
                  size: 18,
                  color: _deepGreen,
                ),
                label: const Text(
                  'Back to Map',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: _deepGreen,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white.withValues(
                    alpha: (0.6).toDouble(),
                  ),
                  side: BorderSide(
                    color: _deepGreen.withValues(alpha: (0.35).toDouble()),
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ] else if (hasRestart) ...[
            SizedBox(
              width: double.infinity,
              height: primaryH,
              child: ElevatedButton.icon(
                onPressed: () {
                  AudioManager().playUIClick();
                  widget.onRestart?.call();
                },
                icon: const Icon(Icons.refresh_rounded, size: 20),
                label: const Text(
                  'Restart Level',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _deepGreen,
                  foregroundColor: _cream,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: secondaryH,
              child: OutlinedButton.icon(
                onPressed: () {
                  AudioManager().playUIClick();
                  widget.onBackToMap();
                },
                icon: const Icon(
                  Icons.map_rounded,
                  size: 18,
                  color: _deepGreen,
                ),
                label: const Text(
                  'Back to Map',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: _deepGreen,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white.withValues(
                    alpha: (0.6).toDouble(),
                  ),
                  side: BorderSide(
                    color: _deepGreen.withValues(alpha: (0.35).toDouble()),
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ] else
            SizedBox(
              width: double.infinity,
              height: primaryH,
              child: ElevatedButton.icon(
                onPressed: () {
                  AudioManager().playUIClick();
                  widget.onBackToMap();
                },
                icon: const Icon(Icons.map_rounded, size: 20),
                label: const Text(
                  'Back to Map',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _deepGreen,
                  foregroundColor: _cream,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Star extends StatelessWidget {
  final bool filled;
  final double size;
  const _Star({required this.filled, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled
            ? const Color(0xFFE8B547).withValues(alpha: (0.18).toDouble())
            : Colors.white.withValues(alpha: (0.08).toDouble()),
        border: Border.all(
          color: filled
              ? const Color(0xFFE8B547).withValues(alpha: (0.6).toDouble())
              : Colors.white.withValues(alpha: (0.25).toDouble()),
          width: 1.5,
        ),
        boxShadow: filled
            ? [
                BoxShadow(
                  color: const Color(
                    0xFFE8B547,
                  ).withValues(alpha: (0.5).toDouble()),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Icon(
        filled ? Icons.star_rounded : Icons.star_outline_rounded,
        color: filled
            ? const Color(0xFFE8B547)
            : Colors.white.withValues(alpha: (0.4).toDouble()),
        size: size * 0.65,
      ),
    );
  }
}
