import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_japan_tools/presentation/settings/widgets/export_done_dialog.dart';
import 'package:my_japan_tools/presentation/settings/widgets/settings_action_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:path_provider/path_provider.dart';

/// Manages vocabulary asset files (vocabulary1-N.json) and a writable
/// custom_vocabulary.json stored in app documents.
///
/// Export: bundles all asset vocab files + custom file into a ZIP.
/// Import: reads a ZIP or JSON file, adds ONLY entries not already present
///         (dedup key = kana + '|' + kanji).
class VocabularyBackupCard extends StatefulWidget {
  const VocabularyBackupCard({super.key});

  @override
  State<VocabularyBackupCard> createState() => _VocabularyBackupCardState();
}

class _VocabularyBackupCardState extends State<VocabularyBackupCard> {
  int _assetCount = 0;
  int _customCount = 0;
  bool _isExporting = false;
  bool _isImporting = false;
  double _exportProgress = 0;
  double _importProgress = 0;

  @override
  void initState() {
    super.initState();
    _loadCounts();
  }

  // ── Paths ──────────────────────────────────────────────────────────────────

  Future<File> get _customFile async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/custom_vocabulary.json');
  }

  Future<Directory> _getDownloadsDir() async {
    if (Platform.isAndroid) {
      final ext = await getExternalStorageDirectory();
      if (ext != null) {
        var root = ext;
        for (int i = 0; i < 4; i++) {
          root = root.parent;
        }
        final dl = Directory('${root.path}/Download');
        if (dl.existsSync()) return dl;
      }
    }
    return getApplicationDocumentsDirectory();
  }

  // ── Load all asset vocabulary files (1, 2, 3, …) until one is missing ─────

  Future<List<Map<String, dynamic>>> _loadAssetVocab() async {
    final all = <Map<String, dynamic>>[];
    for (var i = 1; ; i++) {
      try {
        final raw =
            await rootBundle.loadString('assets/data/vocabulary$i.json');
        final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
        all.addAll(list);
      } on FlutterError catch (e) {
        if (e.message.contains('Unable to load asset') && i > 1) break;
        rethrow;
      }
    }
    return all;
  }

  Future<List<Map<String, dynamic>>> _loadCustomVocab() async {
    final file = await _customFile;
    if (!file.existsSync()) return [];
    try {
      final raw = await file.readAsString();
      return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  // ── Unique dedup key ───────────────────────────────────────────────────────

  String _key(Map<String, dynamic> entry) {
    final kana = (entry['kana'] as String? ?? '').trim();
    final kanji = (entry['kanji'] as String? ?? '').trim();
    return '$kana|$kanji';
  }

  // ── Count display ──────────────────────────────────────────────────────────

  Future<void> _loadCounts() async {
    final asset = await _loadAssetVocab();
    final custom = await _loadCustomVocab();
    if (mounted) {
      setState(() {
        _assetCount = asset.length;
        _customCount = custom.length;
      });
    }
  }

  // ── Export ─────────────────────────────────────────────────────────────────

  Future<void> _export() async {
    setState(() {
      _isExporting = true;
      _exportProgress = 0;
    });

    try {
      final archive = Archive();

      // Collect asset file names first to know total steps
      final assetFileNames = <String>[];
      for (var i = 1; ; i++) {
        final name = 'vocabulary$i.json';
        try {
          await rootBundle.loadString('assets/data/$name');
          assetFileNames.add(name);
        } on FlutterError catch (e) {
          if (e.message.contains('Unable to load asset') && i > 1) break;
          rethrow;
        }
      }

      final custom = await _loadCustomVocab();
      final totalSteps = assetFileNames.length + (custom.isNotEmpty ? 1 : 0);
      var done = 0;

      for (final name in assetFileNames) {
        final raw = await rootBundle.loadString('assets/data/$name');
        final bytes = utf8.encode(raw);
        archive.addFile(ArchiveFile(name, bytes.length, bytes));
        done++;
        if (mounted) setState(() => _exportProgress = done / totalSteps);
      }

      // Include custom vocabulary if it exists
      if (custom.isNotEmpty) {
        final raw = jsonEncode(custom);
        final bytes = utf8.encode(raw);
        archive.addFile(ArchiveFile('custom_vocabulary.json', bytes.length, bytes));
        done++;
        if (mounted) setState(() => _exportProgress = done / totalSteps);
      }

      final zipBytes = ZipEncoder().encode(archive);
      if (zipBytes.isEmpty) throw Exception('ZipEncoder returned empty bytes');

      final downloadsDir = await _getDownloadsDir();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final zipPath = '${downloadsDir.path}/vocabulary_backup_$timestamp.zip';
      await File(zipPath).writeAsBytes(zipBytes);

      final totalEntries = _assetCount + _customCount;
      if (mounted) {
        setState(() => _isExporting = false);
        showExportDoneDialog(
          context,
          title: 'Backup Vocabulary Selesai',
          filePath: zipPath,
          summary:
              '$totalEntries entri (${assetFileNames.length} file) berhasil di-export.',
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isExporting = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Export gagal: $e')));
      }
    }
  }

  // ── Import (merge — only add entries not already present) ─────────────────

  Future<void> _import() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip', 'json'],
    );
    if (result == null || result.files.single.path == null) return;

    setState(() {
      _isImporting = true;
      _importProgress = 0;
    });

    try {
      final path = result.files.single.path!;
      final incoming = await _extractEntries(path);

      if (incoming.isEmpty) {
        if (mounted) {
          setState(() => _isImporting = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tidak ada entri ditemukan di file.')),
          );
        }
        return;
      }

      // Build existing key set (asset + custom)
      final assetVocab = await _loadAssetVocab();
      final customVocab = await _loadCustomVocab();
      final existingKeys = {
        ...assetVocab.map(_key),
        ...customVocab.map(_key),
      };

      // Filter: only entries whose key is not already present
      final newEntries = <Map<String, dynamic>>[];
      for (var i = 0; i < incoming.length; i++) {
        final entry = incoming[i];
        if (!existingKeys.contains(_key(entry))) {
          newEntries.add(entry);
          existingKeys.add(_key(entry)); // prevent intra-import dupes
        }
        if (mounted) {
          setState(() => _importProgress = (i + 1) / incoming.length);
        }
      }

      if (newEntries.isEmpty) {
        if (mounted) {
          setState(() => _isImporting = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content:
                    Text('Semua entri sudah ada — tidak ada yang ditambahkan.')),
          );
        }
        return;
      }

      // Merge into custom vocabulary
      final merged = [...customVocab, ...newEntries];
      final file = await _customFile;
      await file.writeAsString(jsonEncode(merged));

      await _loadCounts();
      if (mounted) {
        setState(() => _isImporting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${newEntries.length} entri baru ditambahkan'
              '${incoming.length - newEntries.length > 0 ? ' (${incoming.length - newEntries.length} duplikat dilewati)' : ''}.',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isImporting = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Import gagal: $e')));
      }
    }
  }

  /// Reads a .zip or .json file and returns a flat list of vocabulary entries.
  Future<List<Map<String, dynamic>>> _extractEntries(String path) async {
    final all = <Map<String, dynamic>>[];

    if (path.endsWith('.zip')) {
      final bytes = await File(path).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      for (final f in archive.files) {
        if (!f.isFile || !f.name.endsWith('.json')) continue;
        final raw = utf8.decode(f.content as List<int>);
        _parseJsonInto(raw, all);
      }
    } else {
      final raw = await File(path).readAsString();
      _parseJsonInto(raw, all);
    }

    return all;
  }

  void _parseJsonInto(String raw, List<Map<String, dynamic>> out) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        out.addAll(decoded.whereType<Map<String, dynamic>>());
      } else if (decoded is Map && decoded['vocabulary'] is List) {
        out.addAll((decoded['vocabulary'] as List).whereType<Map<String, dynamic>>());
      }
    } catch (_) {}
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final busy = _isExporting || _isImporting;
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.menu_book_rounded,
            iconColor: AppColors.blue,
            title: 'Vocabulary Database',
            subtitle: _assetCount == 0
                ? 'Memuat...'
                : '$_assetCount entri bawaan'
                    '${_customCount > 0 ? ' · +$_customCount kustom' : ''}',
          ),
          const SizedBox(height: 8),
          _InfoRow(
            'Duplikat dicegah otomatis — import hanya menambah entri baru.',
          ),
          const SizedBox(height: 16),
          if (_isExporting)
            _ProgressRow(Icons.upload_rounded, AppColors.blue, 'Mengekspor',
                _exportProgress),
          if (_isImporting)
            _ProgressRow(Icons.download_rounded, AppColors.coral, 'Mengimpor',
                _importProgress),
          if (_isExporting || _isImporting) const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SettingsActionButton(
                  label: 'Export ZIP',
                  icon: Icons.upload_rounded,
                  color: AppColors.blue,
                  onTap: busy ? null : _export,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SettingsActionButton(
                  label: 'Import & Merge',
                  icon: Icons.merge_rounded,
                  color: AppColors.coral,
                  onTap: busy ? null : _import,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Private sub-widgets ──────────────────────────────────────────────────────

class _CardHeader extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  const _CardHeader({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: AppColors.bg, borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Style().latin(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text)),
              Text(subtitle,
                  style:
                      Style().latin(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String text;
  const _InfoRow(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.info_outline_rounded,
            size: 13, color: AppColors.textMuted),
        const SizedBox(width: 6),
        Expanded(
          child: Text(text,
              style: Style().latin(fontSize: 11, color: AppColors.textMuted)),
        ),
      ],
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final double progress;
  const _ProgressRow(this.icon, this.color, this.label, this.progress);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 6),
            Text(
              '$label... ${(progress * 100).toStringAsFixed(0)}%',
              style: Style().latin(
                  fontSize: 12, color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            color: color,
            backgroundColor: color.withValues(alpha: 0.15),
          ),
        ),
      ],
    );
  }
}
