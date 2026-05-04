import 'dart:ui';
import 'package:flutter/material.dart';

import '../utils/audio_manager.dart';

/// A self-contained pause overlay for the EcoSort game.
///
/// Usage:
/// ```dart
/// showDialog(
///   context: context,
///   barrierColor: Colors.black.withValues(alpha: 0.55),
///   barrierDismissible: false,
///   builder: (_) => PausedOverlay(
///     score: 120,
///     resolved: 8,
///     wrong: 2,
///     onResume: () => Navigator.pop(context),
///     onRestart: () { Navigator.pop(context); /* your restart logic */ },
///     onQuit:    () { Navigator.pop(context); /* your quit logic    */ },
///   ),
/// );
/// ```
class PausedOverlay extends StatelessWidget {
  final int score;
  final int resolved;
  final int wrong;
  final VoidCallback onResume;
  final VoidCallback onRestart;
  final VoidCallback onQuit;

  // Eco palette — kept local so it won't clash with your app theme.
  static const _deepGreen = Color(0xFF2E5D3A);
  static const _midGreen = Color(0xFF4A8B5C);
  static const _softGreen = Color(0xFFCFE3D2);
  static const _cream = Color(0xFFF5F1E4);
  static const _accentGold = Color(0xFFE8B547);
  static const _danger = Color(0xFFC0533A);

  const PausedOverlay({
    super.key,
    required this.score,
    required this.resolved,
    required this.wrong,
    required this.onResume,
    required this.onRestart,
    required this.onQuit,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 330),
            child: Container(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
              decoration: BoxDecoration(
                color: _cream,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _deepGreen.withValues(alpha: 0.15), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: _deepGreen.withValues(alpha: 0.25),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                    ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Pause badge
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: _deepGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.pause_rounded, color: _cream, size: 30),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Game Paused',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: _deepGreen,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Take a breath — the planet can wait 🌱',
                    style: TextStyle(
                      fontSize: 11,
                      color: _deepGreen.withValues(alpha: 0.65),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Stats row
                  Row(
                    children: [
                      Expanded(child: _statCard('Score', '$score', Icons.eco_rounded, _midGreen)),
                      const SizedBox(width: 6),
                      Expanded(child: _statCard('Resolved', '$resolved', Icons.check_circle_rounded, _accentGold)),
                      const SizedBox(width: 6),
                      Expanded(child: _statCard('Wrong', '$wrong', Icons.close_rounded, _danger)),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Primary action
                  _primaryButton(
                    label: 'Resume',
                    icon: Icons.play_arrow_rounded,
                    onTap: () {
                      AudioManager().playUIClick();
                      onResume();
                    },
                  ),
                  const SizedBox(height: 10),

                  // Secondary actions
                  Row(
                    children: [
                      Expanded(
                        child: _secondaryButton(
                          label: 'Restart',
                          icon: Icons.refresh_rounded,
                          onTap: () {
                            AudioManager().playUIClick();
                            onRestart();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _secondaryButton(
                          label: 'Quit',
                          icon: Icons.home_rounded,
                          onTap: () {
                            AudioManager().playUIClick();
                            onQuit();
                          },
                          danger: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: _softGreen.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _deepGreen.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: _deepGreen,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: _deepGreen.withValues(alpha: 0.7),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _primaryButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 20),
        label: Text(
          label,
          style: const TextStyle(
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
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _secondaryButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    bool danger = false,
  }) {
    final color = danger ? _danger : _deepGreen;
    return SizedBox(
      height: 42,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18, color: color),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.6),
          side: BorderSide(color: color.withValues(alpha: 0.35), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
