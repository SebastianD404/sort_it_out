class LeaderboardEntry {
  const LeaderboardEntry({
    required this.userId,
    required this.username,
    required this.highestLevel,
    required this.totalBestScore,
    required this.totalStars,
  });

  final int userId;
  final String username;
  final int highestLevel;
  final int totalBestScore;
  final int totalStars;
}
