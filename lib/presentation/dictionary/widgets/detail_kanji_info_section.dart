import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class MnemonicSection extends StatelessWidget {
  final DictionaryEntry entry;

  const MnemonicSection({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    const amber = Color(0xFFF0A040);
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              children: [
                const Icon(Icons.lightbulb_outline_rounded, color: amber, size: 14),
                const SizedBox(width: 6),
                Text('MNEMONIC', style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  right: -10,
                  top: -22,
                  child: Text(
                    entry.kanji,
                    style: Style().jp(fontSize: 120, fontWeight: FontWeight.w900, color: amber.withValues(alpha: 0.06), height: 1),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('“', style: Style().jp(fontSize: 30, fontWeight: FontWeight.bold, color: amber, height: 1)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        entry.mnemonicScene,
                        style: Style().latin(fontSize: 14.5, fontWeight: FontWeight.w500, color: AppColors.text, fontStyle: FontStyle.italic, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BreakdownSection extends StatelessWidget {
  final DictionaryEntry entry;
  final Map<String, dynamic>? radicalMetadata;

  const BreakdownSection({
    super.key,
    required this.entry,
    this.radicalMetadata,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text('STRUCTURAL BREAKDOWN', style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6)),
          ),
          const SizedBox(height: 10),
          if (entry.radical != null)
            _buildItem(
              glyph: _radicalVariant(
                base: entry.radical!.character,
                position: entry.radical!.position,
              ),
              label: entry.radical!.name,
              desc: 'Kangxi radical #${entry.radical!.radicalNumber}',
              tag: 'RADICAL',
              tagColor: AppColors.blue,
            ),
          if (_componentRadicals.isNotEmpty)
            ..._componentRadicals.map((component) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _buildItem(
                glyph: _stringValue(component, ['component', 'character', 'variant']),
                label: _componentRadicalLabel(component),
                desc: _componentRadicalDesc(component),
                tag: 'BUSHOU',
                tagColor: AppColors.textMuted,
                tagBgColor: AppColors.surfaceHi,
              ),
            ))
          else if (entry.components != null)
            ...entry.components!.map((comp) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _buildItem(
                glyph: _componentVariant(comp.character, comp.position),
                label: comp.meaning ?? comp.role,
                desc: _componentDesc(comp.character, comp.position),
                tag: comp.role.toUpperCase(),
                tagColor: AppColors.textMuted,
                tagBgColor: AppColors.surfaceHi,
              ),
            )),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> get _componentRadicals {
    final raw = radicalMetadata?['components_radical'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .toList();
  }

  String _radicalVariant({required String base, String? position}) {
    final radical = radicalMetadata?['radical'];
    if (radical is Map<String, dynamic>) {
      final variant = radical['variant'];
      if (variant is String && variant.isNotEmpty) return variant;
    }
    return _variantFor(base, position);
  }

  String _componentVariant(String component, String? position) {
    final componentRadical = _componentRadicals.where((item) {
      final itemComponent = _stringValue(item, ['component', 'character']);
      return itemComponent == component;
    }).firstOrNull;

    if (componentRadical != null) {
      final variant = _stringValue(componentRadical, ['variant', 'component']);
      if (variant.isNotEmpty) return variant;
    }
    return _variantFor(component, position);
  }

  String _componentDesc(String component, String? position) {
    final base = _radicalBaseFor(component, position);
    final id = _kangxiIdFor(base);
    if (id == null) return 'Component of ${entry.kanji}';
    return 'Kangxi radical #$id · $base';
  }

  String _componentRadicalLabel(Map<String, dynamic> component) {
    final base = _stringValue(component, ['base', 'radical']);
    if (base.isEmpty) return 'Radical component';
    return 'Radical $base';
  }

  String _componentRadicalDesc(Map<String, dynamic> component) {
    final id = component['kangxi_id'] ?? component['kangxi_radical_id'];
    final position = component['position'];
    final idText = id == null ? 'Kangxi radical' : 'Kangxi radical #$id';
    if (position is String && position.isNotEmpty) return '$idText · $position';
    return idText;
  }

  String _stringValue(Map<String, dynamic> map, List<String> keys) {
    for (final key in keys) {
      final value = map[key];
      if (value is String && value.isNotEmpty) return value;
    }
    return '';
  }

  String _variantFor(String base, String? position) {
    return switch ((base, position)) {
      ('人', 'left') => '亻',
      ('人', 'top') => '𠆢',
      ('水', 'left') => '氵',
      ('火', 'bottom') => '灬',
      ('手', 'left') => '扌',
      ('心', 'left') => '忄',
      ('言', 'left') => '訁',
      ('示', 'left') => '礻',
      ('辵', _) => '辶',
      ('艸', _) => '艹',
      ('竹', _) => '⺮',
      ('糸', 'left') => '糹',
      ('金', 'left') => '釒',
      ('玉', 'left') => '王',
      ('刀', 'right') => '刂',
      ('攴', 'right') => '攵',
      ('邑', 'right') => '阝',
      ('阜', 'left') => '阝',
      ('雨', 'top') => '⻗',
      ('食', 'left') => '飠',
      ('老', _) => '耂',
      ('羊', 'top') => '⺶',
      ('牛', 'top') => '⺧',
      ('爪', 'top') => '爫',
      _ => base,
    };
  }

  String _radicalBaseFor(String component, String? position) {
    return switch (component) {
      '亻' || '𠆢' => '人',
      '氵' => '水',
      '灬' => '火',
      '扌' => '手',
      '忄' => '心',
      '訁' => '言',
      '礻' => '示',
      '辶' => '辵',
      '艹' => '艸',
      '⺮' => '竹',
      '糹' => '糸',
      '釒' => '金',
      '王' when position == 'left' => '玉',
      '刂' => '刀',
      '攵' => '攴',
      '阝' when position == 'right' => '邑',
      '阝' => '阜',
      '⻗' => '雨',
      '飠' => '食',
      '耂' => '老',
      '⺶' => '羊',
      '⺧' => '牛',
      '爫' => '爪',
      _ => component,
    };
  }

  int? _kangxiIdFor(String base) {
    return const {
      '一': 1,
      '丨': 2,
      '丶': 3,
      '丿': 4,
      '乙': 5,
      '亅': 6,
      '二': 7,
      '亠': 8,
      '人': 9,
      '儿': 10,
      '入': 11,
      '八': 12,
      '冂': 13,
      '冖': 14,
      '凵': 17,
      '刀': 18,
      '力': 19,
      '勹': 20,
      '匕': 21,
      '十': 24,
      '卜': 25,
      '卩': 26,
      '厂': 27,
      '又': 29,
      '口': 30,
      '囗': 31,
      '土': 32,
      '士': 33,
      '夂': 34,
      '夕': 36,
      '大': 37,
      '女': 38,
      '子': 39,
      '宀': 40,
      '寸': 41,
      '小': 42,
      '尸': 44,
      '山': 46,
      '川': 47,
      '工': 48,
      '己': 49,
      '巾': 50,
      '干': 51,
      '幺': 52,
      '广': 53,
      '廴': 54,
      '廾': 55,
      '弋': 56,
      '弓': 57,
      '彳': 60,
      '心': 61,
      '戈': 62,
      '手': 64,
      '攴': 66,
      '斤': 69,
      '方': 70,
      '日': 72,
      '曰': 73,
      '月': 74,
      '木': 75,
      '欠': 76,
      '止': 77,
      '殳': 79,
      '毋': 80,
      '氏': 83,
      '气': 84,
      '水': 85,
      '火': 86,
      '爪': 87,
      '牛': 93,
      '犬': 94,
      '玉': 96,
      '田': 102,
      '疒': 104,
      '癶': 105,
      '白': 106,
      '皿': 108,
      '目': 109,
      '矢': 111,
      '石': 112,
      '示': 113,
      '禾': 115,
      '穴': 116,
      '立': 117,
      '竹': 118,
      '糸': 120,
      '网': 122,
      '羊': 123,
      '老': 125,
      '耳': 128,
      '聿': 129,
      '肉': 130,
      '自': 132,
      '舌': 135,
      '舟': 137,
      '艸': 140,
      '行': 144,
      '襾': 146,
      '見': 147,
      '言': 149,
      '豆': 151,
      '貝': 154,
      '走': 156,
      '足': 157,
      '車': 159,
      '辛': 160,
      '辵': 162,
      '邑': 163,
      '里': 166,
      '金': 167,
      '長': 168,
      '門': 169,
      '隶': 171,
      '隹': 172,
      '雨': 173,
      '音': 180,
      '頁': 181,
      '飛': 183,
      '食': 184,
      '馬': 187,
      '高': 189,
      '魚': 195,
    }[base];
  }

  Widget _buildItem({
    required String glyph,
    required String label,
    required String desc,
    required String tag,
    required Color tagColor,
    Color? tagBgColor,
  }) {
    final bg = tagBgColor ?? tagColor.withValues(alpha: 0.1);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.line)),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: AppColors.surfaceHi, borderRadius: BorderRadius.circular(11)),
            alignment: Alignment.center,
            child: Text(glyph, style: Style().jp(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.text)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Style().latin(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.text)),
                const SizedBox(height: 1),
                Text(desc, style: Style().latin(fontSize: 11, color: AppColors.textDim)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
            child: Text(tag, style: Style().latin(fontSize: 9.5, fontWeight: FontWeight.bold, color: tagColor, letterSpacing: 1.2)),
          ),
        ],
      ),
    );
  }
}
