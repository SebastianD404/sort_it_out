import 'package:flutter/material.dart';

import '../../data/progress_database.dart';
import '../../models/game_settings.dart';
import '../navigation/app_routes.dart';
import '../navigation/phone_navigation_bar.dart';
import '../../theme/app_theme.dart';
import '../../utils/audio_manager.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final ProgressDatabase _db = ProgressDatabase.instance;

  bool _isLoading = true;
  bool _soundEnabled = true;
  bool _hintsEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final String playerName = await _db.getPlayerName();
    final GameSettings settings = await _db.getSettings();

    if (!mounted) {
      return;
    }

    setState(() {
      _nameController.text = playerName;
      _soundEnabled = settings.soundEnabled;
      _hintsEnabled = settings.hintsEnabled;
      _isLoading = false;
    });
  }

  Future<void> _saveSettings() async {
    try {
      await _db.savePlayerName(
        _nameController.text.trim().isEmpty
            ? 'Player'
            : _nameController.text.trim(),
      );
      await _db.saveSettings(
        GameSettings(soundEnabled: _soundEnabled, hintsEnabled: _hintsEnabled),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name is unavailable. Try another one.')),
      );
      return;
    }

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Settings saved.')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBar: const PhoneNavigationBar(currentIndex: 3),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppShadows.card,
                  ),
                  padding: const EdgeInsets.all(22),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withAlpha(41),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(14),
                        child: const Icon(
                          Icons.settings_suggest_rounded,
                          color: AppColors.primaryDark,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personalize your experience',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.foreground,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Store your player name and adjust sound and hint preferences for a more polished game session.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.muted,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Profile',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 12),
                _SettingsCard(
                  icon: Icons.person_rounded,
                  title: 'Player Name',
                  subtitle: 'Used for your local profile',
                  trailingOnNewLine: true,
                  trailing: TextField(
                    controller: _nameController,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Player name',
                      filled: true,
                      fillColor: AppColors.background,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Preferences',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 12),
                _SettingsCard(
                  icon: Icons.volume_up_rounded,
                  title: 'Sound',
                  subtitle: 'Toggle game audio effects',
                  trailing: Switch.adaptive(
                    activeThumbColor: AppColors.primary,
                    activeTrackColor: AppColors.primary.withAlpha(80),
                    value: _soundEnabled,
                    onChanged: (value) {
                      setState(() {
                        _soundEnabled = value;
                      });
                      // Mute/unmute audio immediately
                      AudioManager().setMuted(!_soundEnabled);
                    },
                  ),
                ),
                const SizedBox(height: 12),
                _SettingsCard(
                  icon: Icons.lightbulb_circle_rounded,
                  title: 'Hints',
                  subtitle: 'Show quick sorting hints during play',
                  trailing: Switch.adaptive(
                    activeThumbColor: AppColors.primary,
                    activeTrackColor: AppColors.primary.withAlpha(80),
                    value: _hintsEnabled,
                    onChanged: (value) {
                      setState(() {
                        _hintsEnabled = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _saveSettings,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save Settings'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    debugPrint('User logout initiated from settings');
                    await _db.logoutUser();
                    if (!context.mounted) {
                      return;
                    }
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil(AppRoutes.auth, (route) => false);
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Log Out'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    side: BorderSide(color: AppColors.border),
                    foregroundColor: AppColors.foreground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.trailingOnNewLine = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;
  final bool trailingOnNewLine;

  @override
  Widget build(BuildContext context) {
    final cardContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withAlpha(41),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(icon, color: AppColors.primaryDark, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (trailingOnNewLine) ...[
          const SizedBox(height: 18),
          SizedBox(width: double.infinity, child: trailing),
        ],
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: trailingOnNewLine
          ? cardContent
          : Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withAlpha(41),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Icon(icon, color: AppColors.primaryDark, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                trailing,
              ],
            ),
    );
  }
}
