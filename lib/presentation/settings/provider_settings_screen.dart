// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:convert';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_japan_tools/domain/models/settings/settings_model.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/settings/codex_oauth.dart';
import 'package:my_japan_tools/presentation/settings/provider_models.dart';
import 'package:my_japan_tools/presentation/settings/widgets/openrouter_model_picker_sheet.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class ProviderSettingsScreen extends StatefulWidget {
  const ProviderSettingsScreen({super.key});
  @override
  State<ProviderSettingsScreen> createState() => _ProviderSettingsScreenState();
}

class _ProviderSettingsScreenState extends State<ProviderSettingsScreen> {
  late final SettingsRepository _settingsRepo;
  SettingsModel? _settings;

  final _apiKeyCtrl = TextEditingController();
  String _provider = 'openrouter';
  String _model    = '';
  bool   _showKey        = false;
  bool   _loadingModels  = false;
  bool   _checkingCredits = false;
  bool   _loggingIn      = false;
  List<Map<String, String>> _orModels = [];
  String? _error;
  double? _orCreditsRemaining;
  String  _openAiEmail = '';

  static const _providers = [
    {'id': 'openrouter', 'label': 'OpenRouter',   'url': 'https://openrouter.ai/api/v1'},
    {'id': 'openai',     'label': 'OpenAI (Sub)', 'url': 'https://api.openai.com/v1'},
    {'id': 'groq',       'label': 'Groq',          'url': 'https://api.groq.com/openai/v1'},
    {'id': 'gemini',     'label': 'Gemini',        'url': 'https://generativelanguage.googleapis.com'},
    {'id': 'nvidia',     'label': 'NVIDIA NIM',    'url': 'https://integrate.api.nvidia.com/v1'},
  ];

  @override
  void initState() {
    super.initState();
    _settingsRepo = inject<SettingsRepository>();
    _loadSettings();
  }

  @override
  void dispose() { _apiKeyCtrl.dispose(); super.dispose(); }

  Future<void> _loadSettings() async {
    final s      = await _settingsRepo.getSettings();
    final tokens = await loadOpenAITokens();
    setState(() {
      _settings          = s;
      _provider          = s.aiProvider;
      _model             = _modelFor(s, s.aiProvider);
      _apiKeyCtrl.text   = _keyFor(s, s.aiProvider);
      _openAiEmail       = tokens?.email ?? '';
    });
  }

  String _keyFor(SettingsModel s, String p) => switch (p) {
    'openrouter' => s.openRouterApiKey ?? '',
    'gemini'     => s.geminiApiKey ?? '',
    'groq'       => s.groqApiKey ?? '',
    'openai'     => '',
    _            => s.nvidiaApiKey ?? '',
  };

  String _modelFor(SettingsModel s, String p) => switch (p) {
    'nvidia' => s.nvidiaModel,
    'gemini' => s.geminiModel,
    'openai' => s.aiModel.isEmpty ? 'gpt-4o' : s.aiModel,
    _        => s.aiModel,
  };

  Future<void> _save() async {
    if (_settings == null) return;
    final key     = _apiKeyCtrl.text.trim();
    final isChat  = ['openrouter', 'openai', 'groq'].contains(_provider);
    final updated = _settings!.copyWith(
      aiProvider:       _provider,
      aiModel:          isChat            ? _model : _settings!.aiModel,
      nvidiaModel:      _provider == 'nvidia' ? _model : _settings!.nvidiaModel,
      geminiModel:      _provider == 'gemini' ? _model : _settings!.geminiModel,
      openRouterApiKey: _provider == 'openrouter' ? key : _settings!.openRouterApiKey,
      geminiApiKey:     _provider == 'gemini'     ? key : _settings!.geminiApiKey,
      groqApiKey:       _provider == 'groq'       ? key : _settings!.groqApiKey,
      nvidiaApiKey:     _provider == 'nvidia'     ? key : _settings!.nvidiaApiKey,
      aiBaseUrl:        _providers.firstWhere((p) => p['id'] == _provider)['url']!,
    );
    await _settingsRepo.saveSettings(updated);
    setState(() => _settings = updated);
  }

  Future<void> _loginOpenAI() async {
    setState(() { _loggingIn = true; _error = null; });
    try {
      final tokens = await loginOpenAI();
      setState(() { _openAiEmail = tokens.email; _model = 'gpt-4o'; });
      await _save();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loggingIn = false);
    }
  }

  Future<void> _logoutOpenAI() async {
    await clearOpenAITokens();
    setState(() => _openAiEmail = '');
  }

  Future<void> _checkOrCredits() async {
    final key = _apiKeyCtrl.text.trim();
    if (key.isEmpty) { setState(() => _error = "API Key wajib diisi"); return; }
    setState(() { _checkingCredits = true; _error = null; });
    try {
      final res = await http.get(Uri.parse('https://openrouter.ai/api/v1/credits'),
          headers: {'Authorization': 'Bearer $key'});
      if (res.statusCode == 200) {
        final d = jsonDecode(res.body)['data'] as Map<String, dynamic>;
        setState(() {
          _orCreditsRemaining = (d['total_credits'] as num).toDouble() - (d['total_usage'] as num).toDouble();
          _checkingCredits    = false;
        });
      } else { setState(() { _error = "Credits gagal (${res.statusCode})"; _checkingCredits = false; }); }
    } catch (e) { setState(() { _error = "$e"; _checkingCredits = false; }); }
  }

  Future<void> _fetchOrModels() async {
    final key = _apiKeyCtrl.text.trim();
    if (key.isEmpty) { setState(() => _error = "API Key wajib diisi"); return; }
    setState(() { _loadingModels = true; _error = null; });
    await _save();
    try {
      final res = await http.get(Uri.parse('https://openrouter.ai/api/v1/models'),
          headers: {'Authorization': 'Bearer $key', 'Content-Type': 'application/json'});
      if (res.statusCode == 200) {
        final list = (jsonDecode(res.body)['data'] as List).map((m) {
          final pricing = (m['pricing'] as Map?)?.cast<String, dynamic>() ?? {};
          final arch    = (m['architecture'] as Map?)?.cast<String, dynamic>() ?? {};
          final inputs  = (arch['input_modalities'] as List? ?? []).cast<String>();
          final price   = double.tryParse(pricing['prompt']?.toString() ?? '0') ?? 0;
          return {
            'id': m['id'].toString(), 'name': m['name']?.toString() ?? m['id'].toString(),
            'ctx': (m['context_length'] ?? 0).toString(), 'price': (price * 1_000_000).toStringAsFixed(2),
            'is_free': price == 0 ? '1' : '0', 'has_audio': inputs.contains('audio') ? '1' : '0',
            'modality': arch['modality']?.toString() ?? 'text->text',
          };
        }).toList()..sort((a, b) => a['id']!.compareTo(b['id']!));
        setState(() { _orModels = list; _loadingModels = false; });
      } else { setState(() { _error = "Gagal (${res.statusCode})"; _loadingModels = false; }); }
    } catch (e) { setState(() { _error = "$e"; _loadingModels = false; }); }
  }

  void _openPicker(List<Map<String, String>> models) => showModalBottomSheet(
    context: context, isScrollControlled: true, backgroundColor: AppColors.bg,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => OpenRouterModelPickerSheet(
      models: models, selectedModel: _model,
      onModelSelected: (m) { setState(() => _model = m); _save(); },
    ),
  );

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    if (_settings == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        _header(context),
        Expanded(child: ListView(padding: const EdgeInsets.all(20), children: [
          _heroCard(),
          const SizedBox(height: 32),
          _section("LLM PROVIDER"),
          const SizedBox(height: 16),
          _providerList(),
          const SizedBox(height: 32),
          if (_provider == 'openai') _openAiCard() else ...[
            _section("API KEY"),
            const SizedBox(height: 16),
            _keyInput(),
          ],
          const SizedBox(height: 32),
          _section("MODEL"),
          const SizedBox(height: 16),
          _modelSelector(),
        ])),
      ])),
    );
  }

  // ── Widgets ────────────────────────────────────────────────────────────────

  Widget _header(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      AppIconButton(icon: Icons.arrow_back_ios_new_rounded, onPressed: () => context.router.back()),
      Column(children: [
        Text("SETTINGS", style: Style().latin(fontSize: 10, color: AppColors.textMuted, letterSpacing: 1)),
        Text("Model provider", style: Style().latin(fontSize: 16, fontWeight: FontWeight.bold)),
      ]),
      AppPill(
        text: _provider == 'openai'
            ? (_openAiEmail.isNotEmpty ? "Connected" : "No Login")
            : (_apiKeyCtrl.text.isNotEmpty ? "Configured" : "No Key"),
        textColor: Colors.white, color: AppColors.textDim, filled: true,
      ),
    ]),
  );

  Widget _heroCard() => AppCard(
    color: AppColors.lavender.withValues(alpha: 0.08),
    border: Border.all(color: AppColors.lavender.withValues(alpha: 0.2)),
    child: Row(children: [
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.auto_awesome_rounded, color: AppColors.bg, size: 20),
      ),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Bring your own AI", style: Style().latin(fontSize: 13, fontWeight: FontWeight.bold)),
        Text("Quiz generation runs on your provider. Keys stay on-device.",
            style: Style().latin(fontSize: 11, color: AppColors.textMuted, height: 1.4)),
      ])),
    ]),
  );

  Widget _section(String title) => Text(title,
    style: Style().latin(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.2));

  Widget _providerList() => Column(
    children: _providers.map((p) {
      final on = _provider == p['id'];
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GestureDetector(
          onTap: () {
            setState(() {
              _provider = p['id']!; _orModels = [];
              _model = _modelFor(_settings!, p['id']!);
              _apiKeyCtrl.text = _keyFor(_settings!, p['id']!);
            });
            _save();
          },
          child: AppCard(
            border: Border.all(color: on ? AppColors.lavender : AppColors.line, width: 1.5),
            color: on ? AppColors.lavender.withValues(alpha: 0.08) : AppColors.surfaceLo,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p['label']!, style: Style().latin(fontSize: 14, fontWeight: FontWeight.bold)),
                Text(p['url']!, style: Style().latin(fontSize: 10, color: AppColors.textMuted),
                    overflow: TextOverflow.ellipsis),
              ])),
              if (_badgeFor(p['id']!).isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.lavender.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(_badgeFor(p['id']!),
                      style: Style().latin(fontSize: 10, color: AppColors.lavender)),
                ),
              Icon(on ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded,
                  color: on ? AppColors.lavender : AppColors.textDim, size: 18),
            ]),
          ),
        ),
      );
    }).toList(),
  );

  String _badgeFor(String id) => switch (id) {
    'openai'  => 'Subscription',
    'nvidia'  => '${kNvidiaModels.length} models',
    'gemini'  => '${kGeminiModels.length} models',
    _         => '',
  };

  Widget _keyInput() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(children: [
          const Icon(Icons.lock_outline_rounded, size: 18, color: AppColors.textMuted),
          const SizedBox(width: 12),
          Expanded(child: TextField(
            controller: _apiKeyCtrl, obscureText: !_showKey, onChanged: (_) => _save(),
            style: Style().latin(fontSize: 13, letterSpacing: 1),
            decoration: const InputDecoration(border: InputBorder.none, hintText: "Enter your API key",
                hintStyle: TextStyle(color: AppColors.textDim)),
          )),
          IconButton(
            icon: Icon(_showKey ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                size: 18, color: AppColors.textMuted),
            onPressed: () => setState(() => _showKey = !_showKey),
          ),
        ]),
      ),
      if (_error != null) Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(_error!, style: Style().latin(fontSize: 12, color: AppColors.coral)),
      ),
    ],
  );

  Widget _openAiCard() => AppCard(
    padding: const EdgeInsets.all(16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (_openAiEmail.isNotEmpty) ...[
        Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: AppColors.mint.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.verified_user_rounded, color: AppColors.mint, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Logged in as", style: Style().latin(fontSize: 10, color: AppColors.textMuted)),
            Text(_openAiEmail, style: Style().latin(fontSize: 13, fontWeight: FontWeight.bold),
                maxLines: 1, overflow: TextOverflow.ellipsis),
          ])),
        ]),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _logoutOpenAI,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.coral.withValues(alpha: 0.5)),
                borderRadius: BorderRadius.circular(10)),
            child: Center(child: Text("Logout",
                style: Style().latin(fontSize: 13, color: AppColors.coral, fontWeight: FontWeight.bold))),
          ),
        ),
      ] else ...[
        if (_error != null) Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(_error!, style: Style().latin(fontSize: 12, color: AppColors.coral)),
        ),
        GestureDetector(
          onTap: _loggingIn ? null : _loginOpenAI,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.lavender.withValues(alpha: 0.1),
              border: Border.all(color: AppColors.lavender),
              borderRadius: BorderRadius.circular(10),
            ),
            child: _loggingIn
                ? const Center(child: SizedBox(width: 16, height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.lavender)))
                : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Icon(Icons.open_in_browser_rounded, size: 18, color: AppColors.lavender),
                    const SizedBox(width: 8),
                    Text("Login dengan ChatGPT",
                        style: Style().latin(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.lavender)),
                  ]),
          ),
        ),
      ],
    ]),
  );

  Widget _modelSelector() {
    final models = switch (_provider) {
      'nvidia'  => kNvidiaModels,
      'gemini'  => kGeminiModels,
      'openai'  => kOpenAIModels,
      _         => _orModels,
    };
    final needsFetch = _provider == 'openrouter' && _orModels.isEmpty;
    final btnLabel   = needsFetch ? "Load Models dari OpenRouter" : "Pilih Model (${models.length} tersedia)";

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: AppColors.lavender.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.psychology_rounded, color: AppColors.lavender, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Model aktif", style: Style().latin(fontSize: 10, color: AppColors.textMuted)),
            const SizedBox(height: 2),
            Text(_model.isEmpty ? "Belum ada model" : _model,
                style: Style().latin(fontSize: 14, fontWeight: FontWeight.bold),
                maxLines: 1, overflow: TextOverflow.ellipsis),
          ])),
        ]),
        if (_provider == 'openrouter') ...[
          const SizedBox(height: 12),
          GestureDetector(
            onTap: _checkingCredits ? null : _checkOrCredits,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              decoration: BoxDecoration(color: AppColors.surfaceLo,
                  border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(10)),
              child: Row(children: [
                _checkingCredits
                    ? const SizedBox(width: 14, height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textDim))
                    : const Icon(Icons.account_balance_wallet_rounded, size: 16, color: AppColors.textMuted),
                const SizedBox(width: 10),
                Text("Check Credits", style: Style().latin(fontSize: 13, color: AppColors.textMuted)),
                const Spacer(),
                if (_orCreditsRemaining != null)
                  Text("\$${_orCreditsRemaining!.toStringAsFixed(4)} remaining",
                      style: Style().latin(fontSize: 13, fontWeight: FontWeight.bold,
                          color: _orCreditsRemaining! > 0 ? AppColors.mint : AppColors.coral)),
              ]),
            ),
          ),
        ],
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _loadingModels ? null : () async {
            if (needsFetch) await _fetchOrModels();
            if (models.isNotEmpty && mounted) _openPicker(models);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.line), borderRadius: BorderRadius.circular(10)),
            child: _loadingModels
                ? const Center(child: SizedBox(width: 16, height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textDim)))
                : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Icon(Icons.list_rounded, size: 16, color: AppColors.text),
                    const SizedBox(width: 8),
                    Text(btnLabel, style: Style().latin(fontSize: 13, fontWeight: FontWeight.bold)),
                  ]),
          ),
        ),
      ]),
    );
  }
}
