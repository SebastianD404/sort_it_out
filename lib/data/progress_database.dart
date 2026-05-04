import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/auth_user.dart';
import '../models/game_settings.dart';
import '../models/leaderboard_entry.dart';
import '../models/level_result.dart';
import 'star_rating.dart';

class ProgressDatabase {
  ProgressDatabase._();

  static final ProgressDatabase instance = ProgressDatabase._();

  static const String _dbName = 'sort_it_out.db';

  static const String _usersTable = 'users';
  static const String _sessionTable = 'auth_session';
  static const String _progressTable = 'user_progress';
  static const String _resultsTable = 'user_level_results';
  static const String _bestScoresTable = 'user_best_scores';
  static const String _settingsTable = 'user_settings';
  static const String _metricsTable = 'user_metrics';

  // Legacy tables from early builds (single local profile).
  static const String _legacyProgressTable = 'player_progress';
  static const String _legacyResultsTable = 'level_results';
  static const String _legacyBestScoresTable = 'best_scores';
  static const String _legacyProfileTable = 'player_profile';
  static const String _legacySettingsTable = 'game_settings';

  Database? _database;
  Future<Database>? _databaseFuture;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    if (_databaseFuture != null) {
      return _databaseFuture!;
    }

    _databaseFuture = _openDatabase();
    try {
      final Database db = await _databaseFuture!;
      _database = db;
      return db;
    } catch (_) {
      _databaseFuture = null;
      rethrow;
    }
  }

  Future<Database> _openDatabase() async {
    final String dbDirectory = await _getDatabaseDirectory();
    final String dbPath = p.join(dbDirectory, _dbName);
    final Database db = await openDatabase(
      dbPath,
      version: 3,
      onCreate: (Database db, int version) async {
        await _createSchema(db);
      },
      onUpgrade: (Database db, int oldVersion, int newVersion) async {
        if (oldVersion < 3) {
          await _createSchema(db);
          await _migrateLegacyDataToUsers(db);
        }
      },
    );

    return db;
  }

  Future<String> _getDatabaseDirectory() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      await directory.create(recursive: true);
      return directory.path;
    } catch (_) {
      return await getDatabasesPath();
    }
  }

  String _hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  Future<void> _createSchema(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_usersTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        email TEXT NOT NULL UNIQUE,
        password_hash TEXT NOT NULL,
        created_at TEXT NOT NULL,
        last_login_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_sessionTable (
        id INTEGER PRIMARY KEY,
        user_id INTEGER,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(user_id) REFERENCES $_usersTable(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_progressTable (
        user_id INTEGER PRIMARY KEY,
        highest_unlocked_level INTEGER NOT NULL DEFAULT 1,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(user_id) REFERENCES $_usersTable(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_resultsTable (
        user_id INTEGER NOT NULL,
        level_number INTEGER NOT NULL,
        did_win INTEGER NOT NULL,
        correct_sorted INTEGER NOT NULL,
        wrong_sorted INTEGER NOT NULL,
        pile_ups INTEGER NOT NULL,
        contamination_percent REAL NOT NULL,
        score INTEGER NOT NULL,
        played_at TEXT NOT NULL,
        PRIMARY KEY (user_id, level_number),
        FOREIGN KEY(user_id) REFERENCES $_usersTable(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_bestScoresTable (
        user_id INTEGER NOT NULL,
        level_number INTEGER NOT NULL,
        best_score INTEGER NOT NULL,
        updated_at TEXT NOT NULL,
        PRIMARY KEY (user_id, level_number),
        FOREIGN KEY(user_id) REFERENCES $_usersTable(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_settingsTable (
        user_id INTEGER PRIMARY KEY,
        sound_enabled INTEGER NOT NULL,
        hints_enabled INTEGER NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(user_id) REFERENCES $_usersTable(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_metricsTable (
        user_id INTEGER PRIMARY KEY,
        highest_level INTEGER NOT NULL,
        total_best_score INTEGER NOT NULL,
        total_stars INTEGER NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(user_id) REFERENCES $_usersTable(id)
      )
    ''');

    await db.insert(_sessionTable, <String, Object?>{
      'id': 1,
      'user_id': null,
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<bool> _tableExists(Database db, String tableName) async {
    final List<Map<String, Object?>> rows = await db.query(
      'sqlite_master',
      columns: <String>['name'],
      where: 'type = ? AND name = ?',
      whereArgs: <Object>['table', tableName],
      limit: 1,
    );

    return rows.isNotEmpty;
  }

  Future<void> _migrateLegacyDataToUsers(Database db) async {
    final bool hasLegacyProfile = await _tableExists(db, _legacyProfileTable);
    final bool hasUsers = await _tableExists(db, _usersTable);

    if (!hasUsers) {
      return;
    }

    // Avoid duplicate migration when v3 tables are already populated.
    final List<Map<String, Object?>> users = await db.query(
      _usersTable,
      limit: 1,
    );
    if (users.isNotEmpty) {
      return;
    }

    String migratedName = 'Player';
    if (hasLegacyProfile) {
      final List<Map<String, Object?>> profileRows = await db.query(
        _legacyProfileTable,
        where: 'id = ?',
        whereArgs: <Object>[1],
        limit: 1,
      );
      if (profileRows.isNotEmpty) {
        migratedName =
            (profileRows.first['player_name'] as String?) ?? 'Player';
      }
    }

    final String now = DateTime.now().toIso8601String();
    final String normalizedName = migratedName.trim().isEmpty
        ? 'Player'
        : migratedName.trim();
    final String migratedEmail =
        '${normalizedName.toLowerCase().replaceAll(' ', '_')}@local.game';

    final int userId = await db.insert(_usersTable, <String, Object>{
      'username': normalizedName,
      'email': migratedEmail,
      'password_hash': _hashPassword('password'),
      'created_at': now,
      'last_login_at': now,
    });

    int highestUnlockedLevel = 1;
    if (await _tableExists(db, _legacyProgressTable)) {
      final List<Map<String, Object?>> progressRows = await db.query(
        _legacyProgressTable,
        columns: <String>['highest_unlocked_level'],
        where: 'id = ?',
        whereArgs: <Object>[1],
        limit: 1,
      );
      if (progressRows.isNotEmpty) {
        highestUnlockedLevel =
            (progressRows.first['highest_unlocked_level'] as int?) ?? 1;
      }
    }

    await db.insert(_progressTable, <String, Object>{
      'user_id': userId,
      'highest_unlocked_level': highestUnlockedLevel,
      'updated_at': now,
    }, conflictAlgorithm: ConflictAlgorithm.replace);

    if (await _tableExists(db, _legacySettingsTable)) {
      final List<Map<String, Object?>> settingsRows = await db.query(
        _legacySettingsTable,
        where: 'id = ?',
        whereArgs: <Object>[1],
        limit: 1,
      );
      if (settingsRows.isNotEmpty) {
        final Map<String, Object?> row = settingsRows.first;
        await db.insert(_settingsTable, <String, Object>{
          'user_id': userId,
          'sound_enabled': ((row['sound_enabled'] as int?) ?? 1),
          'hints_enabled': ((row['hints_enabled'] as int?) ?? 1),
          'updated_at': now,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }

    if (await _tableExists(db, _legacyResultsTable)) {
      final List<Map<String, Object?>> resultRows = await db.query(
        _legacyResultsTable,
      );
      for (final Map<String, Object?> row in resultRows) {
        await db.insert(_resultsTable, <String, Object?>{
          'user_id': userId,
          'level_number': row['level_number'],
          'did_win': row['did_win'],
          'correct_sorted': row['correct_sorted'],
          'wrong_sorted': row['wrong_sorted'],
          'pile_ups': row['pile_ups'],
          'contamination_percent': row['contamination_percent'],
          'score': row['score'],
          'played_at': row['played_at'] ?? now,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }

    if (await _tableExists(db, _legacyBestScoresTable)) {
      final List<Map<String, Object?>> bestRows = await db.query(
        _legacyBestScoresTable,
      );
      for (final Map<String, Object?> row in bestRows) {
        await db.insert(_bestScoresTable, <String, Object?>{
          'user_id': userId,
          'level_number': row['level_number'],
          'best_score': row['best_score'],
          'updated_at': row['updated_at'] ?? now,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }

    await db.insert(_sessionTable, <String, Object?>{
      'id': 1,
      'user_id': userId,
      'updated_at': now,
    }, conflictAlgorithm: ConflictAlgorithm.replace);

    await _rebuildMetricsForUserInDb(db, userId);
  }

  Future<int?> getActiveUserId() async {
    final Database db = await database;
    final List<Map<String, Object?>> rows = await db.query(
      _sessionTable,
      columns: <String>['user_id'],
      where: 'id = ?',
      whereArgs: <Object>[1],
      limit: 1,
    );

    if (rows.isEmpty) {
      return null;
    }

    return rows.first['user_id'] as int?;
  }

  Future<int> _requireActiveUserId() async {
    final int? userId = await getActiveUserId();
    if (userId == null) {
      throw StateError('No active user session.');
    }
    return userId;
  }

  Future<AuthUser?> getCurrentUser() async {
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return null;
    }

    final Database db = await database;
    try {
      final List<Map<String, Object?>> rows = await db.query(
        _usersTable,
        columns: <String>['id', 'username', 'email'],
        where: 'id = ?',
        whereArgs: <Object>[userId],
        limit: 1,
      );

      if (rows.isEmpty) {
        return null;
      }

      final Map<String, Object?> row = rows.first;
      return AuthUser(
        id: (row['id'] as int?) ?? 0,
        username: (row['username'] as String?) ?? 'Player',
        email: (row['email'] as String?) ?? '',
      );
    } catch (e) {
      debugPrint('Error fetching current user: $e');
      return null;
    }
  }

  Future<String?> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    final String cleanName = username.trim();
    final String cleanEmail = email.trim().toLowerCase();

    if (cleanName.length < 3) {
      return 'Username must be at least 3 characters.';
    }
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      return 'Please enter a valid email address.';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters.';
    }

    final Database db = await database;
    final String now = DateTime.now().toIso8601String();

    int userId = 0;
    try {
      await db.transaction((Transaction txn) async {
        userId = await txn.insert(_usersTable, <String, Object>{
          'username': cleanName,
          'email': cleanEmail,
          'password_hash': _hashPassword(password),
          'created_at': now,
          'last_login_at': now,
        });

        await txn.insert(_sessionTable, <String, Object>{
          'id': 1,
          'user_id': userId,
          'updated_at': now,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      });
    } on DatabaseException catch (error) {
      final String message = error.toString().toLowerCase();
      if (message.contains('username')) {
        return 'That username is already taken.';
      }
      if (message.contains('email')) {
        return 'That email is already registered.';
      }
      return 'Unable to create account right now. Please try again.';
    }

    if (userId <= 0) {
      return 'Unable to create account right now. Please try again.';
    }

    return null;
  }

  Future<String?> loginUser({
    required String identifier,
    required String password,
  }) async {
    final String cleanIdentifier = identifier.trim();
    final String cleanPasswordHash = _hashPassword(password);

    final Database db = await database;
    final bool byEmail = cleanIdentifier.contains('@');
    final String whereClause = byEmail
        ? 'LOWER(email) = ?'
        : 'LOWER(username) = ?';

    final List<Map<String, Object?>> rows = await db.query(
      _usersTable,
      columns: <String>['id', 'password_hash'],
      where: whereClause,
      whereArgs: <Object>[cleanIdentifier.toLowerCase()],
      limit: 1,
    );

    if (rows.isEmpty) {
      return 'Account not found.';
    }

    final Map<String, Object?> row = rows.first;
    final String storedHash = (row['password_hash'] as String?) ?? '';
    if (storedHash != cleanPasswordHash) {
      return 'Invalid password.';
    }

    final int userId = (row['id'] as int?) ?? 0;
    if (userId <= 0) {
      return 'Unable to sign in. Please try again.';
    }

    await db.update(
      _usersTable,
      <String, Object>{'last_login_at': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: <Object>[userId],
    );

    await _createDefaultUserRows(userId);
    await _setActiveUser(userId);
    return null;
  }

  Future<void> _setActiveUser(int userId) async {
    final Database db = await database;
    await db.insert(_sessionTable, <String, Object>{
      'id': 1,
      'user_id': userId,
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> _createDefaultUserRows(int userId) async {
    final Database db = await database;
    final String now = DateTime.now().toIso8601String();

    await db.insert(_progressTable, <String, Object>{
      'user_id': userId,
      'highest_unlocked_level': 1,
      'updated_at': now,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);

    await db.insert(_settingsTable, <String, Object>{
      'user_id': userId,
      'sound_enabled': 1,
      'hints_enabled': 1,
      'updated_at': now,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);

    await db.insert(_metricsTable, <String, Object>{
      'user_id': userId,
      'highest_level': 1,
      'total_best_score': 0,
      'total_stars': 0,
      'updated_at': now,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<void> logoutUser() async {
    final Database db = await database;
    await db.insert(_sessionTable, <String, Object?>{
      'id': 1,
      'user_id': null,
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<int> getHighestUnlockedLevel() async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return 1;
    }

    final List<Map<String, Object?>> rows = await db.query(
      _progressTable,
      columns: <String>['highest_unlocked_level'],
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      limit: 1,
    );

    if (rows.isEmpty) {
      return 1;
    }

    return (rows.first['highest_unlocked_level'] as int?) ?? 1;
  }

  Future<void> saveHighestUnlockedLevel(int highestUnlockedLevel) async {
    final Database db = await database;
    final int userId = await _requireActiveUserId();
    await db.insert(_progressTable, <String, Object>{
      'user_id': userId,
      'highest_unlocked_level': highestUnlockedLevel,
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);

    await _rebuildMetricsForUser(userId);
  }

  Future<void> saveLevelResult(LevelResult result) async {
    final Database db = await database;
    final int userId = await _requireActiveUserId();

    await db.insert(_resultsTable, <String, Object>{
      'user_id': userId,
      'level_number': result.levelNumber,
      'did_win': result.didWin ? 1 : 0,
      'correct_sorted': result.correctSorted,
      'wrong_sorted': result.wrongSorted,
      'pile_ups': result.pileUps,
      'contamination_percent': result.contaminationPercent,
      'score': result.score,
      'played_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);

    final int currentBest = await getBestScoreForLevel(result.levelNumber);
    if (result.score > currentBest) {
      await db.insert(_bestScoresTable, <String, Object>{
        'user_id': userId,
        'level_number': result.levelNumber,
        'best_score': result.score,
        'updated_at': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await _rebuildMetricsForUser(userId);
  }

  Future<Map<int, LevelResult>> getLatestResultsByLevel() async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return <int, LevelResult>{};
    }

    final List<Map<String, Object?>> rows = await db.query(
      _resultsTable,
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      orderBy: 'level_number ASC',
    );

    final Map<int, LevelResult> resultMap = <int, LevelResult>{};

    for (final Map<String, Object?> row in rows) {
      final int levelNumber = (row['level_number'] as int?) ?? 1;
      resultMap[levelNumber] = LevelResult(
        levelNumber: levelNumber,
        didWin: ((row['did_win'] as int?) ?? 0) == 1,
        correctSorted: (row['correct_sorted'] as int?) ?? 0,
        wrongSorted: (row['wrong_sorted'] as int?) ?? 0,
        pileUps: (row['pile_ups'] as int?) ?? 0,
        contaminationPercent: ((row['contamination_percent'] as num?) ?? 0)
            .toDouble(),
        score: (row['score'] as int?) ?? 0,
      );
    }

    return resultMap;
  }

  Future<int> getBestScoreForLevel(int levelNumber) async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return 0;
    }

    final List<Map<String, Object?>> rows = await db.query(
      _bestScoresTable,
      columns: <String>['best_score'],
      where: 'user_id = ? AND level_number = ?',
      whereArgs: <Object>[userId, levelNumber],
      limit: 1,
    );

    if (rows.isEmpty) {
      return 0;
    }

    return (rows.first['best_score'] as int?) ?? 0;
  }

  Future<Map<int, int>> getBestScoresByLevel() async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return <int, int>{};
    }

    final List<Map<String, Object?>> rows = await db.query(
      _bestScoresTable,
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      orderBy: 'level_number ASC',
    );

    final Map<int, int> result = <int, int>{};
    for (final Map<String, Object?> row in rows) {
      final int level = (row['level_number'] as int?) ?? 1;
      final int bestScore = (row['best_score'] as int?) ?? 0;
      result[level] = bestScore;
    }
    return result;
  }

  Future<int> getTotalBestScoreSum() async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return 0;
    }

    final List<Map<String, Object?>> rows = await db.query(
      _metricsTable,
      columns: <String>['total_best_score'],
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      limit: 1,
    );

    if (rows.isEmpty) {
      return 0;
    }

    return ((rows.first['total_best_score'] as num?) ?? 0).toInt();
  }

  Future<int> getTotalStars() async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return 0;
    }

    final List<Map<String, Object?>> rows = await db.query(
      _metricsTable,
      columns: <String>['total_stars'],
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      limit: 1,
    );

    if (rows.isEmpty) {
      return 0;
    }

    return ((rows.first['total_stars'] as num?) ?? 0).toInt();
  }

  Future<String> getPlayerName() async {
    final AuthUser? user = await getCurrentUser();
    return user?.username ?? 'Player';
  }

  Future<void> savePlayerName(String playerName) async {
    final Database db = await database;
    final int userId = await _requireActiveUserId();
    final String cleanName = playerName.trim().isEmpty
        ? 'Player'
        : playerName.trim();

    await db.update(
      _usersTable,
      <String, Object>{'username': cleanName},
      where: 'id = ?',
      whereArgs: <Object>[userId],
    );
  }

  Future<GameSettings> getSettings() async {
    final Database db = await database;
    final int? userId = await getActiveUserId();
    if (userId == null) {
      return const GameSettings(
        soundEnabled: true,
        hintsEnabled: true,
      );
    }

    final List<Map<String, Object?>> rows = await db.query(
      _settingsTable,
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      limit: 1,
    );

    if (rows.isEmpty) {
      return const GameSettings(
        soundEnabled: true,
        hintsEnabled: true,
      );
    }

    final Map<String, Object?> row = rows.first;
    return GameSettings(
      soundEnabled: ((row['sound_enabled'] as int?) ?? 1) == 1,
      hintsEnabled: ((row['hints_enabled'] as int?) ?? 1) == 1,
    );
  }

  Future<void> saveSettings(GameSettings settings) async {
    final Database db = await database;
    final int userId = await _requireActiveUserId();
    await db.insert(_settingsTable, <String, Object>{
      'user_id': userId,
      'sound_enabled': settings.soundEnabled ? 1 : 0,
      'hints_enabled': settings.hintsEnabled ? 1 : 0,
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<LeaderboardEntry>> getLeaderboardEntries({int limit = 20}) async {
    final Database db = await database;
    final List<Map<String, Object?>> rows = await db.rawQuery(
      '''
      SELECT
        u.id AS user_id,
        u.username AS username,
        COALESCE(m.highest_level, 1) AS highest_level,
        COALESCE(m.total_best_score, 0) AS total_best_score,
        COALESCE(m.total_stars, 0) AS total_stars
      FROM $_usersTable u
      LEFT JOIN $_metricsTable m ON m.user_id = u.id
      ORDER BY
        highest_level DESC,
        total_best_score DESC,
        total_stars DESC,
        u.last_login_at DESC
      LIMIT ?
      ''',
      <Object>[limit],
    );

    return rows.map((Map<String, Object?> row) {
      return LeaderboardEntry(
        userId: (row['user_id'] as int?) ?? 0,
        username: (row['username'] as String?) ?? 'Player',
        highestLevel: ((row['highest_level'] as num?) ?? 1).toInt(),
        totalBestScore: ((row['total_best_score'] as num?) ?? 0).toInt(),
        totalStars: ((row['total_stars'] as num?) ?? 0).toInt(),
      );
    }).toList();
  }

  Future<void> _rebuildMetricsForUser(int userId) async {
    final Database db = await database;
    await _rebuildMetricsForUserInDb(db, userId);
  }

  Future<void> _rebuildMetricsForUserInDb(Database db, int userId) async {
    final List<Map<String, Object?>> progressRows = await db.query(
      _progressTable,
      columns: <String>['highest_unlocked_level'],
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
      limit: 1,
    );
    final int highestLevel = progressRows.isEmpty
        ? 1
        : ((progressRows.first['highest_unlocked_level'] as num?) ?? 1).toInt();

    final List<Map<String, Object?>> totalBestRows = await db.rawQuery(
      'SELECT COALESCE(SUM(best_score), 0) AS total FROM $_bestScoresTable WHERE user_id = ?',
      <Object>[userId],
    );
    final int totalBestScore = ((totalBestRows.first['total'] as num?) ?? 0)
        .toInt();

    final List<Map<String, Object?>> resultRows = await db.query(
      _resultsTable,
      columns: <String>[
        'level_number',
        'did_win',
        'score',
        'contamination_percent',
        'correct_sorted',
        'wrong_sorted',
        'pile_ups',
      ],
      where: 'user_id = ?',
      whereArgs: <Object>[userId],
    );

    int totalStars = 0;
    for (final Map<String, Object?> row in resultRows) {
      final LevelResult result = LevelResult(
        levelNumber: ((row['level_number'] as num?) ?? 0).toInt(),
        didWin: ((row['did_win'] as int?) ?? 0) == 1,
        score: ((row['score'] as num?) ?? 0).toInt(),
        contaminationPercent: ((row['contamination_percent'] as num?) ?? 0)
            .toDouble(),
        correctSorted: ((row['correct_sorted'] as num?) ?? 0).toInt(),
        wrongSorted: ((row['wrong_sorted'] as num?) ?? 0).toInt(),
        pileUps: ((row['pile_ups'] as num?) ?? 0).toInt(),
      );
      totalStars += StarRating.calculateFromResult(result);
    }

    await db.insert(_metricsTable, <String, Object>{
      'user_id': userId,
      'highest_level': highestLevel,
      'total_best_score': totalBestScore,
      'total_stars': totalStars,
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
