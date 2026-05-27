import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/presentation/settings/widgets/export_done_dialog.dart';
import 'package:my_japan_tools/presentation/settings/widgets/settings_action_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:path_provider/path_provider.dart';

class MnemonicBackupCard extends StatefulWidget {
  const MnemonicBackupCard({super.key});

  @override
  State<MnemonicBackupCard> createState() => _MnemonicBackupCardState();
}

class _MnemonicBackupCardState extends State<MnemonicBackupCard> {
  int _imageCount = 0;
  String? _folderPath;
  bool _isExporting = false;
  bool _isImporting = false;
  double _exportProgress = 0;
  double _importProgress = 0;

  @override
  void initState() {
    super.initState();
    _loadInfo();
  }

  Future<String> _getMnemonicFolder() async {
    Directory? base;
    if (Platform.isAndroid) base = await getExternalStorageDirectory();
    base ??= await getApplicationDocumentsDirectory();
    final folder = Directory('${base.path}/kanji_mnemonic_images');
    if (!folder.existsSync()) folder.createSync(recursive: true);
    return folder.path;
  }

  Future<void> _loadInfo() async {
    final path = await _getMnemonicFolder();
    final files = Directory(path)
        .listSync()
        .where((f) => f.path.endsWith('.webp'))
        .toList();
    if (mounted) {
      setState(() {
        _folderPath = path;
        _imageCount = files.length;
      });
    }
  }

  Future<void> _export() async {
    await _loadInfo();
    final folderPath = _folderPath;
    if (folderPath == null) return;

    final files = Directory(folderPath)
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.webp'))
        .toList();

    if (files.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Belum ada gambar di: $folderPath')),
        );
      }
      return;
    }

    setState(() {
      _isExporting = true;
      _exportProgress = 0;
    });

    try {
      final downloadsDir = await _getDownloadsDir();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final zipPath = '${downloadsDir.path}/kanji_mnemonic_backup_$timestamp.zip';

      final archive = Archive();
      for (var i = 0; i < files.length; i++) {
        final file = files[i];
        final filename = file.path.split('/').last;
        final bytes = await file.readAsBytes();
        archive.addFile(ArchiveFile(filename, bytes.length, bytes));
        if (mounted) setState(() => _exportProgress = (i + 1) / files.length);
      }

      final zipBytes = ZipEncoder().encode(archive);
      if (zipBytes.isEmpty) throw Exception('ZipEncoder returned empty bytes');
      await File(zipPath).writeAsBytes(zipBytes);

      if (mounted) {
        setState(() => _isExporting = false);
        showExportDoneDialog(
          context,
          title: 'Backup Mnemonic Selesai',
          filePath: zipPath,
          summary: '${files.length} gambar berhasil di-export.',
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

  Future<void> _import() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
    );
    if (result == null || result.files.single.path == null) return;

    setState(() {
      _isImporting = true;
      _importProgress = 0;
    });

    try {
      final zipPath = result.files.single.path!;
      final folderPath = await _getMnemonicFolder();
      final bytes = await File(zipPath).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      final webpFiles =
          archive.files.where((f) => f.isFile && f.name.endsWith('.webp')).toList();

      for (var i = 0; i < webpFiles.length; i++) {
        final file = webpFiles[i];
        final filename = file.name.split('/').last;
        await File('$folderPath/$filename').writeAsBytes(file.content as List<int>);
        if (mounted) setState(() => _importProgress = (i + 1) / webpFiles.length);
      }

      await _loadInfo();
      if (mounted) {
        setState(() => _isImporting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Berhasil restore ${webpFiles.length} gambar.')),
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

  @override
  Widget build(BuildContext context) {
    final busy = _isExporting || _isImporting;
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.photo_library_rounded,
            title: 'Mnemonic Images',
            subtitle: _imageCount == 0
                ? 'Belum ada gambar tersimpan'
                : '$_imageCount gambar tersimpan',
          ),
          if (_folderPath != null) ...[
            const SizedBox(height: 12),
            _PathBox(_folderPath!),
          ],
          const SizedBox(height: 16),
          if (_isExporting) _ProgressRow(Icons.upload_rounded, AppColors.mint, 'Mengekspor', _exportProgress),
          if (_isImporting) _ProgressRow(Icons.download_rounded, AppColors.lavender, 'Mengimpor', _importProgress),
          if (_isExporting || _isImporting) const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SettingsActionButton(
                  label: 'Export Backup',
                  icon: Icons.upload_rounded,
                  color: AppColors.mint,
                  onTap: busy ? null : _export,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SettingsActionButton(
                  label: 'Import / Restore',
                  icon: Icons.download_rounded,
                  color: AppColors.lavender,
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

// ── Shared private sub-widgets ───────────────────────────────────────────────

class _CardHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _CardHeader(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: AppColors.bg, borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: AppColors.mint, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Style()
                      .latin(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text)),
              Text(subtitle,
                  style: Style().latin(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
        ),
      ],
    );
  }
}

class _PathBox extends StatelessWidget {
  final String path;
  const _PathBox(this.path);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      child: Text(path, style: Style().latin(fontSize: 10, color: AppColors.textDim)),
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
              style: Style()
                  .latin(fontSize: 12, color: color, fontWeight: FontWeight.w600),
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
        const SizedBox(height: 16),
      ],
    );
  }
}
