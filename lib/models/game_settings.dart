class GameSettings {
  const GameSettings({
    required this.soundEnabled,
    required this.hintsEnabled,
  });

  final bool soundEnabled;
  final bool hintsEnabled;

  GameSettings copyWith({
    bool? soundEnabled,
    bool? hintsEnabled,
  }) {
    return GameSettings(
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hintsEnabled: hintsEnabled ?? this.hintsEnabled,
    );
  }
}
