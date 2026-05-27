import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class OpenRouterModelPickerSheet extends StatefulWidget {
  final List<Map<String, String>> models;
  final String selectedModel;
  final Function(String) onModelSelected;

  const OpenRouterModelPickerSheet({
    super.key,
    required this.models,
    required this.selectedModel,
    required this.onModelSelected,
  });

  @override
  State<OpenRouterModelPickerSheet> createState() =>
      _OpenRouterModelPickerSheetState();
}

class _OpenRouterModelPickerSheetState
    extends State<OpenRouterModelPickerSheet> {
  String _filter = 'all'; // 'all' | 'free' | 'audio'
  String _search = '';

  bool get _isRich =>
      widget.models.isNotEmpty && widget.models.first.containsKey('is_free');

  List<Map<String, String>> get _filtered {
    var list = widget.models;
    if (_isRich) {
      if (_filter == 'free') {
        list = list.where((m) => m['is_free'] == '1').toList();
      }
      if (_filter == 'audio') {
        list = list.where((m) => m['has_audio'] == '1').toList();
      }
    }
    if (_search.isNotEmpty) {
      final q = _search.toLowerCase();
      list = list
          .where(
            (m) =>
                m['id']!.toLowerCase().contains(q) ||
                m['name']!.toLowerCase().contains(q),
          )
          .toList();
    }
    return list;
  }

  Map<String, List<Map<String, String>>> _grouped(
    List<Map<String, String>> list,
  ) {
    final groups = <String, List<Map<String, String>>>{};
    for (final m in list) {
      final parts = m['id']!.split('/');
      final key = parts.length > 1 ? parts.first.toUpperCase() : 'OTHER';
      groups.putIfAbsent(key, () => []).add(m);
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    final groups = _grouped(filtered);
    final sortedKeys = groups.keys.toList()..sort();

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (ctx, scrollCtrl) => Column(
        children: [
          _header(context, filtered.length),
          if (_isRich) _filterRow(),
          _searchBar(),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      "Tidak ada model",
                      style: Style().latin(color: AppColors.textMuted),
                    ),
                  )
                : ListView.builder(
                    controller: scrollCtrl,
                    itemCount: sortedKeys.length,
                    itemBuilder: (_, i) {
                      final key = sortedKeys[i];
                      final items = groups[key]!;
                      final hasSelected = items.any(
                        (m) => m['id'] == widget.selectedModel,
                      );
                      return Theme(
                        data: Theme.of(
                          context,
                        ).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          initiallyExpanded: hasSelected,
                          iconColor: AppColors.lavender,
                          collapsedIconColor: AppColors.textDim,
                          title: Text(
                            "$key (${items.length})",
                            style: Style().latin(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: hasSelected
                                  ? AppColors.lavender
                                  : AppColors.text,
                            ),
                          ),
                          children: items
                              .map((m) => _modelTile(context, m))
                              .toList(),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, int count) => Container(
    padding: const EdgeInsets.fromLTRB(16, 16, 8, 12),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColors.line)),
    ),
    child: Row(
      children: [
        const Icon(Icons.list_alt_rounded, color: AppColors.lavender),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pilih Model AI",
                style: Style().latin(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                "$count model tersedia",
                style: Style().latin(fontSize: 11, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textDim),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    ),
  );

  Widget _filterRow() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
    child: Row(
      children: [
        _chip('all', 'Semua'),
        const SizedBox(width: 8),
        _chip('free', 'Free'),
        const SizedBox(width: 8),
        _chip('audio', 'Transcription'),
      ],
    ),
  );

  Widget _chip(String value, String label) {
    final on = _filter == value;
    return GestureDetector(
      onTap: () => setState(() {
        _filter = value;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: on ? AppColors.lavender : AppColors.surfaceLo,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: on ? AppColors.lavender : AppColors.line),
        ),
        child: Text(
          label,
          style: Style().latin(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: on ? Colors.white : AppColors.textMuted,
          ),
        ),
      ),
    );
  }

  Widget _searchBar() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
    child: TextField(
      onChanged: (v) => setState(() => _search = v),
      style: Style().latin(fontSize: 13),
      decoration: InputDecoration(
        hintText: "Cari model…",
        hintStyle: Style().latin(fontSize: 13, color: AppColors.textMuted),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: AppColors.textMuted,
          size: 18,
        ),
        filled: true,
        fillColor: AppColors.surfaceLo,
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );

  Widget _modelTile(BuildContext context, Map<String, String> m) {
    final on = widget.selectedModel == m['id'];
    final isFree = m['is_free'] == '1';
    final hasAudio = m['has_audio'] == '1';
    final ctx = m['ctx'];
    final price = m['price'];

    return GestureDetector(
      onTap: () {
        widget.onModelSelected(m['id']!);
        Navigator.pop(context);
      },
      child: Container(
        color: on
            ? AppColors.lavender.withValues(alpha: 0.08)
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m['name']!,
                    style: Style().latin(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    m['id']!,
                    style: Style().latin(
                      fontSize: 10,
                      color: AppColors.textMuted,
                    ),
                  ),
                  if (_isRich) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        if (isFree) _badge("Free", AppColors.mint),
                        if (hasAudio) ...[
                          if (isFree) const SizedBox(width: 4),
                          _badge("🎤 Audio", AppColors.lavender),
                        ],
                        if (ctx != null && ctx != '0') ...[
                          if (isFree || hasAudio) const SizedBox(width: 4),
                          _badge(
                            _fmtCtx(int.tryParse(ctx) ?? 0),
                            AppColors.textDim,
                          ),
                        ],
                        if (price != null && !isFree) ...[
                          const SizedBox(width: 4),
                          _badge("\$$price/M", AppColors.coral),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            if (on)
              const Icon(
                Icons.check_rounded,
                color: AppColors.lavender,
                size: 18,
              ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.15),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Text(
      text,
      style: Style().latin(
        fontSize: 9,
        color: color,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  String _fmtCtx(int ctx) {
    if (ctx >= 1_000_000) return '${(ctx / 1_000_000).toStringAsFixed(1)}M ctx';
    if (ctx >= 1_000) return '${(ctx / 1_000).toStringAsFixed(0)}K ctx';
    return '$ctx ctx';
  }
}
