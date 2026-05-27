import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/settings/settings_model.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/settings/widgets/mnemonic_backup_card.dart';
import 'package:my_japan_tools/presentation/settings/widgets/settings_item_tile.dart';
import 'package:my_japan_tools/presentation/settings/widgets/settings_section_header.dart';
import 'package:my_japan_tools/presentation/settings/widgets/vocabulary_backup_card.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _repo = inject<SettingsRepository>();
  SettingsModel? _settings;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final s = await _repo.getSettings();
    if (mounted) setState(() => _settings = s);
  }

  Future<void> _toggleLocalAi(bool value) async {
    if (_settings == null) return;
    final updated = _settings!.copyWith(useLocalModel: value);
    await _repo.saveSettings(updated);
    setState(() => _settings = updated);
  }

  @override
  Widget build(BuildContext context) {
    if (_settings == null) {
      return const Scaffold(
        backgroundColor: AppColors.bg,
        body: Center(child: CircularProgressIndicator(color: AppColors.mint)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const SettingsSectionHeader('AI Configuration'),
                  SettingsItemTile(
                    icon: Icons.api_rounded,
                    title: 'AI Provider Settings',
                    subtitle: 'API Keys, Models, and Voices',
                    onTap: () =>
                        context.router.push(const ProviderSettingsRoute()),
                  ),
                  const SizedBox(height: 20),
                  const SettingsSectionHeader('Local AI (Kokoro)'),
                  SettingsItemTile(
                    icon: Icons.download_for_offline_rounded,
                    title: 'Download Local Model',
                    subtitle: 'For offline TTS and STT',
                    onTap: () =>
                        context.router.push(const LocalModelSettingsRoute()),
                  ),
                  SettingsSwitchTile(
                    icon: Icons.offline_bolt_rounded,
                    title: 'Use Local AI (TTS)',
                    value: _settings!.useLocalModel,
                    onChanged: _toggleLocalAi,
                  ),
                  const SizedBox(height: 20),
                  const SettingsSectionHeader('Data & Backup'),
                  const MnemonicBackupCard(),
                  const SizedBox(height: 12),
                  const VocabularyBackupCard(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.router.back(),
          ),
          const SizedBox(width: 8),
          Text(
            'Settings',
            style: Style().latin(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
