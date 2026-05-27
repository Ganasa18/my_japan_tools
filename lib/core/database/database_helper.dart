import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'my_japan_tools.db');
    return await openDatabase(
      path,
      version: 13,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE vault_metadata (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        vault_name TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
    await _createFiturTables(db);
    await _createMangaPageCacheTable(db);
    await _createMangaLocalTables(db);
    await _createPodcastTables(db);
    await _createVocabSenseiCacheTable(db);
    await _createRememorizeTable(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createFiturTables(db);
    }
    if (oldVersion < 3) {
      await db.execute('ALTER TABLE settings ADD COLUMN kokoro_api_url TEXT');
      await db.execute('ALTER TABLE settings ADD COLUMN kokoro_voice TEXT DEFAULT "jf_alpha"');
      await db.execute('ALTER TABLE settings ADD COLUMN kokoro_speed REAL DEFAULT 1.0');
      await db.execute('ALTER TABLE settings ADD COLUMN kokoro_model TEXT DEFAULT "model_quantized.onnx"');
    }
    if (oldVersion < 4) {
      await db.execute('ALTER TABLE settings ADD COLUMN tts_engine TEXT DEFAULT "kokoro"');
    }
    if (oldVersion < 5) {
      await _createMangaPageCacheTable(db);
    }
    if (oldVersion < 6) {
      await _createMangaLocalTables(db);
    }
    if (oldVersion < 7) {
      await db.execute('ALTER TABLE settings ADD COLUMN nvidia_api_key TEXT');
    }
    if (oldVersion < 8) {
      await db.execute('ALTER TABLE settings ADD COLUMN nvidia_model TEXT DEFAULT ""');
      await db.execute('ALTER TABLE settings ADD COLUMN gemini_model TEXT DEFAULT "gemini-2.0-flash"');
    }
    if (oldVersion < 9) {
      await _createPodcastTables(db);
    }
    if (oldVersion < 10) {
      await db.execute('ALTER TABLE settings ADD COLUMN ai_base_url TEXT DEFAULT "https://openrouter.ai/api/v1"');
    }
    if (oldVersion < 11) {
      await db.execute('ALTER TABLE settings ADD COLUMN groq_api_key TEXT');
    }
    if (oldVersion < 12) {
      await _createVocabSenseiCacheTable(db);
    }
    if (oldVersion < 13) {
      await _createRememorizeTable(db);
    }
  }

  Future<void> _createFiturTables(Database db) async {
    // Flashcards table for SRS
    await db.execute('''
      CREATE TABLE flashcards (
        id TEXT PRIMARY KEY,
        type TEXT NOT NULL,
        correct_count INTEGER DEFAULT 0,
        incorrect_count INTEGER DEFAULT 0,
        next_review TEXT,
        srs_level INTEGER DEFAULT 0
      )
    ''');

    // Settings table (single row)
    await db.execute('''
      CREATE TABLE settings (
        id INTEGER PRIMARY KEY,
        openrouter_api_key TEXT,
        gemini_api_key TEXT,
        nvidia_api_key TEXT,
        nvidia_model TEXT DEFAULT '',
        gemini_model TEXT DEFAULT 'gemini-2.0-flash',
        ai_base_url TEXT DEFAULT 'https://openrouter.ai/api/v1',
        openrouter_base_url TEXT DEFAULT 'https://openrouter.ai/api/v1',
        groq_api_key TEXT,
        ai_provider TEXT DEFAULT 'openrouter',
        ai_model TEXT DEFAULT 'gpt-4o-mini',
        use_local_model INTEGER DEFAULT 1,
        sound_enabled INTEGER DEFAULT 1,
        kokoro_api_url TEXT,
        kokoro_voice TEXT DEFAULT 'jf_alpha',
        kokoro_speed REAL DEFAULT 1.0,
        kokoro_model TEXT DEFAULT 'model_quantized.onnx',
        tts_engine TEXT DEFAULT 'kokoro'
      )
    ''');

    // Initialize default settings
    await db.insert('settings', {
      'id': 1,
      'ai_provider': 'openrouter',
      'ai_model': 'gpt-4o-mini',
      'openrouter_base_url': 'https://openrouter.ai/api/v1',
      'use_local_model': 1,
      'sound_enabled': 1,
    });

    // AI Models cache table
    await db.execute('''
      CREATE TABLE ai_models (
        id TEXT PRIMARY KEY,
        name TEXT,
        canonical_slug TEXT,
        provider TEXT,
        cached_at TEXT NOT NULL
      )
    ''');
  }

  // Example Flashcard CRUD
  Future<int> upsertFlashcard(Map<String, dynamic> card) async {
    final db = await database;
    return await db.insert(
      'flashcards',
      card,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getSettings() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('settings', limit: 1);
    if (maps.isNotEmpty) return maps.first;
    return null;
  }

  Future<int> saveSettings(Map<String, dynamic> settings) async {
    final db = await database;
    return await db.insert(
      'settings',
      {...settings, 'id': 1},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // AI Models Cache CRUD
  Future<void> clearAiModels() async {
    final db = await database;
    await db.delete('ai_models');
  }

  Future<void> saveAiModels(List<Map<String, dynamic>> models) async {
    final db = await database;
    final batch = db.batch();
    for (var m in models) {
      batch.insert('ai_models', m, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<List<Map<String, dynamic>>> getAiModels() async {
    final db = await database;
    return await db.query('ai_models');
  }

  // ── Manga local library (downloaded series + chapters) ────────────────────

  Future<void> _createMangaLocalTables(Database db) async {
    await db.execute('''
      CREATE TABLE manga_series_local (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        title_jp TEXT,
        cover_url TEXT,
        description TEXT,
        status TEXT,
        tags TEXT DEFAULT '[]',
        saved_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE manga_chapters_local (
        id TEXT PRIMARY KEY,
        manga_id TEXT NOT NULL,
        chapter_number TEXT NOT NULL,
        title TEXT,
        page_count INTEGER DEFAULT 0,
        local_path TEXT NOT NULL,
        last_read_page INTEGER DEFAULT 0,
        downloaded_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> saveSeriesLocal(Map<String, dynamic> series) async {
    final db = await database;
    await db.insert('manga_series_local', series,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> saveChapterLocal(Map<String, dynamic> chapter) async {
    final db = await database;
    await db.insert('manga_chapters_local', chapter,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getLocalSeries() async {
    final db = await database;
    return db.query('manga_series_local', orderBy: 'saved_at DESC');
  }

  Future<List<Map<String, dynamic>>> getLocalChapters(String mangaId) async {
    final db = await database;
    return db.query(
      'manga_chapters_local',
      where: 'manga_id = ?',
      whereArgs: [mangaId],
      orderBy: 'downloaded_at DESC',
    );
  }

  Future<Map<String, dynamic>?> getMostRecentChapter() async {
    final db = await database;
    final rows = await db.query(
      'manga_chapters_local',
      orderBy: 'downloaded_at DESC',
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> updateLastReadPage(String chapterId, int page) async {
    final db = await database;
    await db.update(
      'manga_chapters_local',
      {'last_read_page': page},
      where: 'id = ?',
      whereArgs: [chapterId],
    );
  }

  Future<void> deleteChapterLocal(String chapterId) async {
    final db = await database;
    await db.delete('manga_chapters_local',
        where: 'id = ?', whereArgs: [chapterId]);
  }

  // ── Manga page OCR/translation cache ──────────────────────────────────────

  Future<void> _createMangaPageCacheTable(Database db) async {
    await db.execute('''
      CREATE TABLE manga_page_cache (
        chapter_id TEXT NOT NULL,
        page_index INTEGER NOT NULL,
        bubbles_json TEXT NOT NULL,
        image_width REAL NOT NULL DEFAULT 0,
        image_height REAL NOT NULL DEFAULT 0,
        cached_at TEXT NOT NULL,
        PRIMARY KEY (chapter_id, page_index)
      )
    ''');
  }

  Future<void> saveMangaPageCache({
    required String chapterId,
    required int pageIndex,
    required String bubblesJson,
    double imageWidth = 0,
    double imageHeight = 0,
  }) async {
    final db = await database;
    await db.insert(
      'manga_page_cache',
      {
        'chapter_id': chapterId,
        'page_index': pageIndex,
        'bubbles_json': bubblesJson,
        'image_width': imageWidth,
        'image_height': imageHeight,
        'cached_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getMangaPageCache(String chapterId, int pageIndex) async {
    final db = await database;
    final rows = await db.query(
      'manga_page_cache',
      where: 'chapter_id = ? AND page_index = ?',
      whereArgs: [chapterId, pageIndex],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<List<Map<String, dynamic>>> getAllMangaPageCache(String chapterId) async {
    final db = await database;
    return await db.query(
      'manga_page_cache',
      where: 'chapter_id = ?',
      whereArgs: [chapterId],
      orderBy: 'page_index ASC',
    );
  }

  // ── Podcast & Shadowing ──────────────────────────────────────────────────

  Future<void> _createPodcastTables(Database db) async {
    await db.execute('''
      CREATE TABLE podcast_channels (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        youtube_channel_id TEXT NOT NULL,
        description TEXT,
        thumbnail_url TEXT,
        tags TEXT DEFAULT '[]',
        is_following INTEGER DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE podcast_episodes (
        id TEXT PRIMARY KEY,
        channel_id TEXT NOT NULL,
        title TEXT NOT NULL,
        video_id TEXT NOT NULL,
        duration_seconds INTEGER DEFAULT 0,
        thumbnail_url TEXT,
        description TEXT,
        jlpt_level TEXT,
        is_downloaded INTEGER DEFAULT 0,
        local_audio_path TEXT,
        local_transcript_path TEXT,
        has_transcript INTEGER DEFAULT 0,
        has_translation INTEGER DEFAULT 0,
        downloaded_bitrate INTEGER DEFAULT 0,
        downloaded_at TEXT,
        last_played_position REAL DEFAULT 0,
        played_percent INTEGER DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE episode_segments (
        episode_id TEXT NOT NULL,
        segment_index INTEGER NOT NULL,
        text TEXT NOT NULL,
        start_time REAL NOT NULL,
        end_time REAL NOT NULL,
        translation TEXT,
        words_json TEXT DEFAULT '[]',
        PRIMARY KEY (episode_id, segment_index)
      )
    ''');
    await db.execute('''
      CREATE TABLE shadowing_sessions (
        id TEXT PRIMARY KEY,
        episode_id TEXT NOT NULL,
        sentence_index INTEGER NOT NULL,
        recording_path TEXT NOT NULL,
        score REAL DEFAULT 0,
        feedback_pills_json TEXT DEFAULT '[]',
        ai_feedback TEXT,
        created_at TEXT NOT NULL
      )
    ''');
  }

  // ── Podcast CRUD ──────────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> getPodcastChannels() async {
    final db = await database;
    return await db.query('podcast_channels', orderBy: 'name ASC');
  }

  Future<Map<String, dynamic>?> getPodcastChannelById(String id) async {
    final db = await database;
    final rows = await db.query('podcast_channels', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> savePodcastChannel(Map<String, dynamic> channel) async {
    final db = await database;
    await db.insert('podcast_channels', channel, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> updatePodcastChannelFollowing(String id, bool isFollowing) async {
    final db = await database;
    await db.update('podcast_channels', {'is_following': isFollowing ? 1 : 0},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getPodcastEpisodesByChannel(String channelId) async {
    final db = await database;
    return await db.query('podcast_episodes',
        where: 'channel_id = ?', whereArgs: [channelId], orderBy: 'downloaded_at DESC');
  }

  Future<Map<String, dynamic>?> getPodcastEpisodeById(String id) async {
    final db = await database;
    final rows = await db.query('podcast_episodes', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> savePodcastEpisode(Map<String, dynamic> episode) async {
    final db = await database;
    await db.insert('podcast_episodes', episode, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getDownloadedEpisodes() async {
    final db = await database;
    return await db.query('podcast_episodes', where: 'is_downloaded = 1', orderBy: 'downloaded_at DESC');
  }

  Future<void> deleteEpisodeData(String id) async {
    final db = await database;
    await db.delete('podcast_episodes', where: 'id = ?', whereArgs: [id]);
    await db.delete('episode_segments', where: 'episode_id = ?', whereArgs: [id]);
    await db.delete('shadowing_sessions', where: 'episode_id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getEpisodeSegments(String episodeId) async {
    final db = await database;
    return await db.query('episode_segments',
        where: 'episode_id = ?', whereArgs: [episodeId], orderBy: 'segment_index ASC');
  }

  Future<void> saveEpisodeSegments(List<Map<String, dynamic>> segments) async {
    final db = await database;
    final batch = db.batch();
    for (var s in segments) {
      batch.insert('episode_segments', s, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<List<Map<String, dynamic>>> getShadowingSessions(String episodeId) async {
    final db = await database;
    return await db.query('shadowing_sessions',
        where: 'episode_id = ?', whereArgs: [episodeId], orderBy: 'created_at DESC');
  }

  Future<void> saveShadowingSession(Map<String, dynamic> session) async {
    final db = await database;
    await db.insert('shadowing_sessions', session, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // ── Vocab Sensei Cache CRUD ───────────────────────────────────────────────

  Future<void> _createVocabSenseiCacheTable(Database db) async {
    await db.execute('''
      CREATE TABLE vocab_sensei_cache (
        word TEXT PRIMARY KEY,
        response_json TEXT NOT NULL,
        cached_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> saveVocabSenseiCache(String word, String responseJson) async {
    final db = await database;
    await db.insert(
      'vocab_sensei_cache',
      {
        'word': word,
        'response_json': responseJson,
        'cached_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getVocabSenseiCache(String word) async {
    final db = await database;
    final rows = await db.query(
      'vocab_sensei_cache',
      where: 'word = ?',
      whereArgs: [word],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first['response_json'] as String?;
  }

  Future<void> clearVocabSenseiCache(String word) async {
    final db = await database;
    await db.delete(
      'vocab_sensei_cache',
      where: 'word = ?',
      whereArgs: [word],
    );
  }

  // ── Rememorize List CRUD ───────────────────────────────────────────────

  Future<void> _createRememorizeTable(Database db) async {
    await db.execute('''
      CREATE TABLE rememorize_list (
        id TEXT PRIMARY KEY,
        entry_id TEXT NOT NULL,
        type TEXT NOT NULL,
        added_at TEXT NOT NULL,
        entry_json TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertRememorize(String id, String entryId, String type, String entryJson) async {
    final db = await database;
    return await db.insert(
      'rememorize_list',
      {
        'id': id,
        'entry_id': entryId,
        'type': type,
        'added_at': DateTime.now().toIso8601String(),
        'entry_json': entryJson,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> deleteRememorize(String id) async {
    final db = await database;
    return await db.delete(
      'rememorize_list',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<bool> checkIsRememorizing(String id) async {
    final db = await database;
    final rows = await db.query(
      'rememorize_list',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<List<Map<String, dynamic>>> getRememorizeList() async {
    final db = await database;
    return await db.query('rememorize_list', orderBy: 'added_at DESC');
  }
}
