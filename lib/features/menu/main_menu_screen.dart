import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../data/progress_database.dart';
import '../navigation/app_routes.dart';
import '../../utils/audio_manager.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> with TickerProviderStateMixin {
  late final AnimationController _entryCtrl;
  late final AnimationController _pulseCtrl;
  late final AnimationController _leafCtrl;

  String _username = 'Player';

  // Eco palette
  static const _green700 = Color(0xFF2E6B45);
  static const _green600 = Color(0xFF3F8B5A);
  static const _green500 = Color(0xFF55A26E);
  static const _green100 = Color(0xFFE6F2E9);
  static const _mint = Color(0xFFE8F4EA);
  static const _cream = Color(0xFFF5F1E1);
  static const _danger = Color(0xFFB4533A);

  @override
  void initState() {
    super.initState();
    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
    _leafCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();

    _loadPlayerName();
    _playMenuMusic(); // Play music when the screen first loads
  }

  void _playMenuMusic() async {
    try {
      await AudioManager().stopAll();
      await AudioManager().audioPlayer.setReleaseMode(ReleaseMode.loop);
      if (!AudioManager().muted && AudioManager().volume > 0) {
        await AudioManager().audioPlayer.play(
          AssetSource('audio/menu_music.mp3'),
          volume: AudioManager().volume,
        );
      }
    } catch (e) {
      // Ignore errors
    }
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _pulseCtrl.dispose();
    _leafCtrl.dispose();
    AudioManager().stopAll();
    super.dispose();
  }

  Future<void> _loadPlayerName() async {
    try {
      final String name = await ProgressDatabase.instance.getPlayerName();
      if (!mounted) return;
      setState(() => _username = name.isNotEmpty ? name : _username);
    } catch (_) {}
  }

  Future<void> _confirmQuit() async {
    final shouldQuit = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Quit Sortit Out?'),
        content: const Text(
          "You'll be signed out and returned to the launcher. Your progress is saved.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Stay', style: TextStyle(color: _green700)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Quit'),
          ),
        ],
      ),
    );
    if (shouldQuit == true) {
      debugPrint('User quit initiated - logging out');
      await ProgressDatabase.instance.logoutUser();
      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.auth,
        (route) => false,
      );
    }
  }

  // --- FIXED NAVIGATION HANDLER ---
  Future<void> _onNavigate(String route) async {
    // 1. Stop menu music before leaving the page
    await AudioManager().stopAll();
    
    // 2. IMPORTANT: Check if the widget is still mounted before using context
    if (!mounted) return; 
    
    // 3. Navigate, and wait until the user pops back to this screen
    await Navigator.of(context).pushNamed(route);
    
    // 4. User is back! Resume the music if the widget is still mounted
    if (mounted) {
      _playMenuMusic();
    }
  }
  // --------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_mint, Color(0xFFEFF3DC), _cream],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _GlowPainter())),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _leafCtrl,
                builder: (context, _) => CustomPaint(painter: _LeavesPainter(_leafCtrl.value)),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(child: _buildBody()),
                  _buildFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const _ExpandableVolumeButton(),
          _ExpandableMenuButton(
            onGuide: () => _onNavigate(AppRoutes.guide),
            onSettings: () => _onNavigate(AppRoutes.settings),
            onQuit: _confirmQuit,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final entry = CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOut);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: AnimatedBuilder(
            animation: entry,
            builder: (_, child) => Opacity(
              opacity: entry.value,
              child: Transform.translate(
                offset: Offset(0, (1 - entry.value) * 24),
                child: child,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _green100,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: _green500.withAlpha(89)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.recycling_rounded, size: 13, color: _green700),
                      SizedBox(width: 6),
                      Text(
                        'ECO PUZZLE',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.6,
                          color: _green700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                ShaderMask(
                  shaderCallback: (rect) => const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_green700, _green600, Color(0xFF7BAE3A)],
                  ).createShader(rect),
                  child: const Text(
                    'Sortit Out',
                    style: TextStyle(
                      fontSize: 52,
                      height: 0.95,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4F6E58),
                    ),
                    children: [
                      const TextSpan(text: 'Welcome back, '),
                      TextSpan(
                        text: _username,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: _green700,
                        ),
                      ),
                      const TextSpan(text: '  '),
                    ],
                  ),
                ),
                const SizedBox(height: 36),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: _green500.withAlpha(46),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: _PrimaryPlayButton(onTap: () => _onNavigate(AppRoutes.play)),
                ),
                const SizedBox(height: 12),

                _SecondaryButton(
                  icon: Icons.emoji_events_rounded,
                  label: 'Leaderboard',
                  onTap: () => _onNavigate(AppRoutes.leaderboard),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => _onNavigate(AppRoutes.about),
            child: const Text(
              'About',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5C7766),
                decoration: TextDecoration.underline,
                decorationColor: Color(0x885C7766),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text('·', style: TextStyle(color: Color(0xFF8AA496), fontSize: 12)),
          const SizedBox(width: 8),
          const Text('v1.0', style: TextStyle(fontSize: 12, color: Color(0xFF5C7766))),
        ],
      ),
    );
  }
}

// ───────────────────────────── Expandable Top Bar Widgets ─────────────────────────────

class _ExpandableVolumeButton extends StatefulWidget {
  const _ExpandableVolumeButton();

  @override
  State<_ExpandableVolumeButton> createState() => _ExpandableVolumeButtonState();
}

class _ExpandableVolumeButtonState extends State<_ExpandableVolumeButton> {
  bool _isExpanded = false;
  double _currentVolume = 0.5;

  @override
  void initState() {
    super.initState();
    _currentVolume = AudioManager().volume;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      height: 42.0,
      width: _isExpanded ? 160.0 : 42.0,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(179),
        borderRadius: BorderRadius.circular(21.0),
        border: Border.all(color: const Color(0xFFCFE0D2)),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    _currentVolume == 0 ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                    size: 19,
                    color: const Color(0xFF2E6B45),
                  ),
                ),
              ),
              if (_isExpanded)
                SizedBox(
                  width: 110,
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 4.0,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.0),
                      overlayShape: const RoundSliderOverlayShape(overlayRadius: 14.0),
                      activeTrackColor: const Color(0xFF3F8B5A),
                      inactiveTrackColor: const Color(0xFFCFE0D2),
                      thumbColor: const Color(0xFF2E6B45),
                      overlayColor: const Color(0xFF3F8B5A).withAlpha(50),
                    ),
                    child: Slider(
                      value: _currentVolume,
                      min: 0.0,
                      max: 1.0,
                      onChanged: (val) {
                        setState(() => _currentVolume = val);
                        AudioManager().setVolume(val);
                        
                        if (AudioManager().muted && val > 0) {
                          AudioManager().setMuted(false);
                        } else if (val == 0) {
                          AudioManager().setMuted(true);
                        }
                      },
                      // Auto-collapse logic is right here!
                      onChangeEnd: (val) {
                        Future.delayed(const Duration(milliseconds: 400), () {
                          if (mounted) {
                            setState(() => _isExpanded = false);
                          }
                        });
                      },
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

class _ExpandableMenuButton extends StatefulWidget {
  final VoidCallback onGuide;
  final VoidCallback onSettings;
  final VoidCallback onQuit;

  const _ExpandableMenuButton({
    required this.onGuide,
    required this.onSettings,
    required this.onQuit,
  });

  @override
  State<_ExpandableMenuButton> createState() => _ExpandableMenuButtonState();
}

class _ExpandableMenuButtonState extends State<_ExpandableMenuButton> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      height: 42.0,
      width: _isExpanded ? 150.0 : 42.0,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(179),
        borderRadius: BorderRadius.circular(21.0),
        border: Border.all(color: const Color(0xFFCFE0D2)),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Row(
            children: [
              if (_isExpanded) ...[
                GestureDetector(
                  onTap: widget.onGuide,
                  child: const SizedBox(
                    width: 36,
                    height: 40,
                    child: Icon(Icons.menu_book_rounded, color: Color(0xFF2E6B45), size: 19),
                  ),
                ),
                GestureDetector(
                  onTap: widget.onSettings,
                  child: const SizedBox(
                    width: 36,
                    height: 40,
                    child: Icon(Icons.settings_rounded, color: Color(0xFF2E6B45), size: 19),
                  ),
                ),
                GestureDetector(
                  onTap: widget.onQuit,
                  child: const SizedBox(
                    width: 36,
                    height: 40,
                    child: Icon(Icons.logout_rounded, color: Color(0xFFB4533A), size: 19),
                  ),
                ),
              ],
              GestureDetector(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    _isExpanded ? Icons.close_rounded : Icons.more_horiz_rounded,
                    size: 19,
                    color: const Color(0xFF2E6B45),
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

// ───────────────────────────────── Main Action Buttons ─────────────────────────────────

class _PrimaryPlayButton extends StatefulWidget {
  final VoidCallback? onTap;
  const _PrimaryPlayButton({this.onTap});

  @override
  State<_PrimaryPlayButton> createState() => _PrimaryPlayButtonState();
}

class _PrimaryPlayButtonState extends State<_PrimaryPlayButton> {
  bool _pressed = false;
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          height: 58,
          transform: Matrix4.translationValues(0, _pressed ? 1 : 0, 0),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF55A26E), Color(0xFF3F8B5A)],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2E6B45).withAlpha(_hover ? 160 : 115),
                blurRadius: _hover ? 30 : 24,
                offset: Offset(0, _hover ? 14 : 12),
                spreadRadius: -8,
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [Colors.white.withAlpha(_hover ? 80 : 56), Colors.white.withAlpha(0)],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: AnimatedOpacity(
                  opacity: _hover ? 0.06 : 0.0,
                  duration: const Duration(milliseconds: 150),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Colors.white.withAlpha(10),
                    ),
                  ),
                ),
              ),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.play_arrow_rounded, size: 24, color: Colors.white),
                    SizedBox(width: 6),
                    Text(
                      'Play',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _SecondaryButton({required this.icon, required this.label, this.onTap});

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 50,
          decoration: BoxDecoration(
            color: _hover ? Colors.white : Colors.white.withAlpha(184),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _hover ? const Color(0xFF7FB890) : const Color(0xFFCFE0D2)),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 18, color: const Color(0xFF2E6B45)),
                const SizedBox(width: 8),
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2E6B45),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────── Painters ─────────────────────────────

class _GlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFFCFE8D3).withAlpha(230), Colors.transparent],
      ).createShader(Rect.fromCircle(center: Offset(size.width * 0.2, 0), radius: size.width * 0.9));
    canvas.drawRect(Offset.zero & size, p1);

    final p2 = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFFF1E7BD).withAlpha(204), Colors.transparent],
      ).createShader(Rect.fromCircle(center: Offset(size.width, size.height), radius: size.width * 0.95));
    canvas.drawRect(Offset.zero & size, p2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LeavesPainter extends CustomPainter {
  final double t;
  _LeavesPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    const count = 12;
    final rng = math.Random(7);
    for (var i = 0; i < count; i++) {
      final phase = (t + i / count) % 1.0;
      final x = rng.nextDouble() * size.width;
      final y = size.height - phase * (size.height + 60);
      final hueShift = rng.nextDouble();
      final color = Color.lerp(const Color(0xFF7BAE3A), const Color(0xFF55A26E), hueShift)!.withAlpha(140);

      final radius = 6 + rng.nextDouble() * 6;
      final angle = phase * math.pi * 2 + i;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle);
      final path = Path()
        ..moveTo(0, -radius)
        ..quadraticBezierTo(radius, 0, 0, radius)
        ..quadraticBezierTo(-radius, 0, 0, -radius)
        ..close();
      canvas.drawPath(path, Paint()..color = color);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _LeavesPainter old) => old.t != t;
}