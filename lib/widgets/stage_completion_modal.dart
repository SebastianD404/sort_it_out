import 'dart:ui';

import 'package:flutter/material.dart';

class StageCompletionModal extends StatefulWidget {
  const StageCompletionModal({super.key});

  @override
  State<StageCompletionModal> createState() => _StageCompletionModalState();
}

class _StageCompletionModalState extends State<StageCompletionModal>
    with TickerProviderStateMixin {
  static const _deepGreen = Color(0xFF2E5D3A);
  static const _midGreen = Color(0xFF4A8B5C);
  static const _softGreen = Color(0xFFCFE3D2);
  static const _cream = Color(0xFFF5F1E4);
  static const _gold = Color(0xFFE8B547);
  static const _muted = Color(0xFF6B7B6E);

  late final AnimationController _entry;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scale = CurvedAnimation(
      parent: _entry,
      curve: Curves.easeOutBack,
    );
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
    final maxHeight = media.size.height - media.padding.top - media.padding.bottom - 48;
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
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_cream, _softGreen],
                ),
                boxShadow: [
                  BoxShadow(
                    color: _deepGreen.withValues(alpha: 0.35),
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
                    // Header
                    Container(
                      padding: EdgeInsets.symmetric(vertical: isCompact ? 18 : 24, horizontal: 18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [_deepGreen, _midGreen],
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.emoji_events,
                            color: _gold,
                            size: isCompact ? 42 : 48,
                          ),
                          SizedBox(height: isCompact ? 8 : 10),
                          Text(
                            'Congratulations!',
                            style: TextStyle(
                              fontSize: isCompact ? 22 : 24,
                              fontWeight: FontWeight.w800,
                              color: _cream,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Content
                    Flexible(
                      child: SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              'You have completed all 15 levels of Stage 1!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isCompact ? 14 : 16,
                                fontWeight: FontWeight.w600,
                                color: _deepGreen,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'You are ready for the next stage.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isCompact ? 13 : 14,
                                fontWeight: FontWeight.w500,
                                color: _muted,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'The next stage will be available in a future update. Stay tuned!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isCompact ? 13 : 14,
                                fontWeight: FontWeight.w500,
                                color: _muted,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Actions
                    Container(
                      width: double.infinity,
                      color: _cream,
                      padding: EdgeInsets.fromLTRB(16, isCompact ? 12 : 16, 16, isCompact ? 14 : 18),
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _deepGreen,
                          foregroundColor: _cream,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: isCompact ? 10 : 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: isCompact ? 15 : 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}