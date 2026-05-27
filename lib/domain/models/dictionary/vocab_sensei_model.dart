class VocabSenseiExplanation {
  final String haiku;
  final String nuanceTitle;
  final String nuanceBody;
  final String patternTitle;
  final String patternBody;
  final List<String> promptChips;
  final String? treeTitle;
  final String? treeRoot1Char;
  final String? treeRoot1Label;
  final String? treeRoot1Sub;
  final String? treeRoot2Char;
  final String? treeRoot2Label;
  final String? treeRoot2Sub;
  final List<VocabSenseiDerivedKanji>? treeDerived;

  // New visual evolution, reading, and historical story fields
  final bool isPictograph;
  final String? timelineOracleChar;
  final String? timelineOracleDesc;
  final String? timelineBronzeChar;
  final String? timelineBronzeDesc;
  final String? timelineSealChar;
  final String? timelineSealDesc;
  final String? timelineModernChar;
  final String? timelineModernDesc;

  final String? readingOnyomiTitle;
  final String? readingOnyomiBody;
  final String? readingKunyomiTitle;
  final String? readingKunyomiBody;

  final String? historicalStory;
  final List<VocabSenseiCompound>? compounds;

  // Bushou breakdown tree fields
  final String? bushouTreeReading;
  final List<VocabSenseiBushouComponent>? bushouComponents;

  const VocabSenseiExplanation({
    required this.haiku,
    required this.nuanceTitle,
    required this.nuanceBody,
    required this.patternTitle,
    required this.patternBody,
    required this.promptChips,
    this.treeTitle,
    this.treeRoot1Char,
    this.treeRoot1Label,
    this.treeRoot1Sub,
    this.treeRoot2Char,
    this.treeRoot2Label,
    this.treeRoot2Sub,
    this.treeDerived,
    this.isPictograph = false,
    this.timelineOracleChar,
    this.timelineOracleDesc,
    this.timelineBronzeChar,
    this.timelineBronzeDesc,
    this.timelineSealChar,
    this.timelineSealDesc,
    this.timelineModernChar,
    this.timelineModernDesc,
    this.readingOnyomiTitle,
    this.readingOnyomiBody,
    this.readingKunyomiTitle,
    this.readingKunyomiBody,
    this.historicalStory,
    this.compounds,
    this.bushouTreeReading,
    this.bushouComponents,
  });

  factory VocabSenseiExplanation.fromJson(Map<String, dynamic> json) {
    final tree = json['tree'] as Map<String, dynamic>?;
    
    List<VocabSenseiDerivedKanji>? derivedList;
    if (tree != null && tree['derived'] is List) {
      derivedList = (tree['derived'] as List)
          .map((item) => VocabSenseiDerivedKanji.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    List<VocabSenseiCompound>? compoundList;
    if (json['compounds'] is List) {
      compoundList = (json['compounds'] as List)
          .map((item) => VocabSenseiCompound.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    return VocabSenseiExplanation(
      haiku: json['haiku'] as String? ?? '',
      nuanceTitle: json['nuanceTitle'] as String? ?? 'Nuansa utama',
      nuanceBody: json['nuanceBody'] as String? ?? '',
      patternTitle: json['patternTitle'] as String? ?? 'Pola kalimat',
      patternBody: json['patternBody'] as String? ?? '',
      promptChips: List<String>.from(json['promptChips'] as List? ?? []),
      treeTitle: tree?['title'] as String?,
      treeRoot1Char: tree?['root1Char'] as String?,
      treeRoot1Label: tree?['root1Label'] as String?,
      treeRoot1Sub: tree?['root1Sub'] as String?,
      treeRoot2Char: tree?['root2Char'] as String?,
      treeRoot2Label: tree?['root2Label'] as String?,
      treeRoot2Sub: tree?['root2Sub'] as String?,
      treeDerived: derivedList,
      
      isPictograph: json['isPictograph'] as bool? ?? false,
      timelineOracleChar: json['timelineOracleChar'] as String?,
      timelineOracleDesc: json['timelineOracleDesc'] as String?,
      timelineBronzeChar: json['timelineBronzeChar'] as String?,
      timelineBronzeDesc: json['timelineBronzeDesc'] as String?,
      timelineSealChar: json['timelineSealChar'] as String?,
      timelineSealDesc: json['timelineSealDesc'] as String?,
      timelineModernChar: json['timelineModernChar'] as String?,
      timelineModernDesc: json['timelineModernDesc'] as String?,
      
      readingOnyomiTitle: json['readingOnyomiTitle'] as String?,
      readingOnyomiBody: json['readingOnyomiBody'] as String?,
      readingKunyomiTitle: json['readingKunyomiTitle'] as String?,
      readingKunyomiBody: json['readingKunyomiBody'] as String?,
      
      historicalStory: json['historicalStory'] as String?,
      compounds: compoundList,
      bushouTreeReading: (json['bushouTree'] as Map<String, dynamic>?)?['reading'] as String?,
      bushouComponents: () {
        final bt = json['bushouTree'] as Map<String, dynamic>?;
        if (bt == null || bt['components'] is! List) return null;
        return (bt['components'] as List)
            .map((c) => VocabSenseiBushouComponent.fromJson(c as Map<String, dynamic>))
            .toList();
      }(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'haiku': haiku,
      'nuanceTitle': nuanceTitle,
      'nuanceBody': nuanceBody,
      'patternTitle': patternTitle,
      'patternBody': patternBody,
      'promptChips': promptChips,
      if (treeTitle != null)
        'tree': {
          'title': treeTitle,
          'root1Char': treeRoot1Char,
          'root1Label': treeRoot1Label,
          'root1Sub': treeRoot1Sub,
          'root2Char': treeRoot2Char,
          'root2Label': treeRoot2Label,
          'root2Sub': treeRoot2Sub,
          'derived': treeDerived?.map((d) => d.toJson()).toList(),
        },
      'isPictograph': isPictograph,
      if (timelineOracleChar != null) 'timelineOracleChar': timelineOracleChar,
      if (timelineOracleDesc != null) 'timelineOracleDesc': timelineOracleDesc,
      if (timelineBronzeChar != null) 'timelineBronzeChar': timelineBronzeChar,
      if (timelineBronzeDesc != null) 'timelineBronzeDesc': timelineBronzeDesc,
      if (timelineSealChar != null) 'timelineSealChar': timelineSealChar,
      if (timelineSealDesc != null) 'timelineSealDesc': timelineSealDesc,
      if (timelineModernChar != null) 'timelineModernChar': timelineModernChar,
      if (timelineModernDesc != null) 'timelineModernDesc': timelineModernDesc,
      
      if (readingOnyomiTitle != null) 'readingOnyomiTitle': readingOnyomiTitle,
      if (readingOnyomiBody != null) 'readingOnyomiBody': readingOnyomiBody,
      if (readingKunyomiTitle != null) 'readingKunyomiTitle': readingKunyomiTitle,
      if (readingKunyomiBody != null) 'readingKunyomiBody': readingKunyomiBody,
      
      if (historicalStory != null) 'historicalStory': historicalStory,
      if (compounds != null) 'compounds': compounds?.map((c) => c.toJson()).toList(),
      if (bushouComponents != null)
        'bushouTree': {
          'reading': bushouTreeReading,
          'components': bushouComponents!.map((c) => c.toJson()).toList(),
        },
    };
  }
}

class VocabSenseiDerivedKanji {
  final String char;
  final String label;

  const VocabSenseiDerivedKanji({
    required this.char,
    required this.label,
  });

  factory VocabSenseiDerivedKanji.fromJson(Map<String, dynamic> json) {
    return VocabSenseiDerivedKanji(
      char: json['char'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'char': char,
      'label': label,
    };
  }
}

class VocabSenseiCompound {
  final String word;
  final String kana;
  final String meaning;
  final String readingPill;

  const VocabSenseiCompound({
    required this.word,
    required this.kana,
    required this.meaning,
    required this.readingPill,
  });

  factory VocabSenseiCompound.fromJson(Map<String, dynamic> json) {
    return VocabSenseiCompound(
      word: json['word'] as String? ?? '',
      kana: json['kana'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      readingPill: json['readingPill'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'kana': kana,
      'meaning': meaning,
      'readingPill': readingPill,
    };
  }
}

class VocabSenseiBushouSubNode {
  final String char;
  final String text;

  const VocabSenseiBushouSubNode({required this.char, required this.text});

  factory VocabSenseiBushouSubNode.fromJson(Map<String, dynamic> json) {
    return VocabSenseiBushouSubNode(
      char: json['char'] as String? ?? '',
      text: json['text'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'char': char, 'text': text};
}

class VocabSenseiBushouComponent {
  final String char;
  final String label;
  final String desc;
  final String colorKey;
  final List<VocabSenseiBushouSubNode> subNodes;

  const VocabSenseiBushouComponent({
    required this.char,
    required this.label,
    required this.desc,
    required this.colorKey,
    required this.subNodes,
  });

  factory VocabSenseiBushouComponent.fromJson(Map<String, dynamic> json) {
    final subList = json['subNodes'] as List? ?? [];
    return VocabSenseiBushouComponent(
      char: json['char'] as String? ?? '',
      label: json['label'] as String? ?? '',
      desc: json['desc'] as String? ?? '',
      colorKey: json['colorKey'] as String? ?? 'teal',
      subNodes: subList
          .map((s) => VocabSenseiBushouSubNode.fromJson(s as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'char': char,
        'label': label,
        'desc': desc,
        'colorKey': colorKey,
        'subNodes': subNodes.map((s) => s.toJson()).toList(),
      };
}
