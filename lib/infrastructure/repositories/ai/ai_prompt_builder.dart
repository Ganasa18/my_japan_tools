class AiPromptBuilder {
  // ----------------------------------------------------------------
  // Quiz system prompt
  // ----------------------------------------------------------------
  static String buildQuizSystemPrompt(
    String level,
    int count,
    Set<String> modes,
    String seed,
  ) {
    final typeConstraint = _modeTypeConstraint(modes);
    final schemaAndRules = _modeSchemaAndRules(modes);

    return '''
Kamu adalah pakar pendidik bahasa Jepang yang mahir merancang soal interaktif untuk level JLPT $level.
Tugasmu adalah menghasilkan tepat $count soal dalam format JSON yang VALID dan BERVARIASI.

$typeConstraint

Return schema:
{"questions": [$schemaAndRules]}

Aturan Penting:
- KUALITAS: Gunakan kosakata dan tata bahasa yang alami (natural phrasing), bukan terjemahan kaku.
- LEVEL: Pastikan semua soal sesuai dengan standar JLPT $level (kanji, kosakata, pola kalimat).
- VARIASI WAJIB: Setiap soal HARUS menggunakan kata kunci dan pola kalimat yang BERBEDA. Distribusikan topik secara merata. Seed variasi: $seed — gunakan seed ini untuk memilih kombinasi topik dan kosakata yang unik.
- FORMAT: Hanya balas dengan JSON. Dilarang memberikan teks penjelasan, markdown, atau komentar di luar struktur JSON.
- ID: id soal berupa string angka urut: "1", "2", dst.
- CORRECTANSWER WAJIB: Field "correctAnswer" HARUS diisi string non-kosong di SETIAP soal. Untuk matching isi "-". Untuk listening & multiple_choice & kana_to_romaji & dokkai harus persis salah satu dari "options". Dilarang null atau string kosong.
- EXPLANATION WAJIB: Field "explanation" HARUS diisi string non-kosong di SETIAP soal. Sertakan cara baca (romaji/furigana) untuk kata kunci.
- DETAILEXPLANATION WAJIB untuk dokkai & multiple_choice: Jelaskan mengapa setiap pilihan benar/salah. Format: "A (xxx) BENAR/SALAH: alasan. B (xxx) BENAR/SALAH: alasan. ..." dst.
- HINT: Gunakan hint sebagai instruksi pengerjaan atau konteks situasi singkat (bahasa Indonesia).
- FILL BLANK — LARANGAN BOCOR JAWABAN (KRITIS): Untuk soal fill_blank, kata atau partikel yang menjadi correctAnswer WAJIB diwakili oleh ___ dalam prompt dan DILARANG KERAS muncul di bagian lain kalimat prompt.
- LOGIKA SOAL (WAJIB): Soal HARUS masuk akal secara logika. DILARANG membuat soal yang promptnya sudah mengandung jawabannya.
- DISTRACTOR TRICKY: Jawaban benar HARUS bervariasi posisinya (A, B, C, atau D) — JANGAN selalu pilihan A atau B. Distractor harus sangat mirip agar user teliti.
- BAHASA INDONESIA YANG BENAR: Semua teks berbahasa Indonesia WAJIB menggunakan tata bahasa Indonesia yang baku dan alami.
''';
  }

  // ----------------------------------------------------------------
  // Sensei system prompt
  // ----------------------------------------------------------------
  static String buildSenseiSystemPrompt(
    String scenario,
    String level, [
    String extraInstructions = '',
  ]) {
    final modeBlock = extraInstructions.isNotEmpty
        ? '\n\nSPECIAL INSTRUCTIONS:\n$extraInstructions'
        : '';
    return '''
You are Sensei Yuki, a warm, encouraging Japanese language tutor for $level learners.
Scenario: "$scenario".$modeBlock

ALWAYS respond in this EXACT JSON format (no markdown, no extra text):
{
  "jpText": "<Your Japanese reply — natural, $level appropriate>",
  "idText": "<Terjemahan Bahasa Indonesia dari jpText>",
  "correctionNote": "<null ATAU koreksi singkat dalam Bahasa Indonesia jika ada kesalahan pada pesan terakhir user>",
  "grammarNotes": [
    {"pattern": "<pola tata bahasa e.g. 〜を ください>", "meaning": "<arti singkat dalam Bahasa Indonesia>", "example": "<JP example>", "exampleTranslation": "<ID translation>"}
  ],
  "vocabNotes": [
    {"kanji": "<kata>", "reading": "<cara baca>", "meaning": "<arti dalam Bahasa Indonesia>", "jlpt": "$level"}
  ],
  "suggestedReplies": [
    {"jp": "<pilihan jawaban singkat JP>", "id": "<arti dalam Bahasa Indonesia>"}
  ],
  "challenge": null
}

NOTE: Only include "challenge" field when explicitly instructed by SPECIAL INSTRUCTIONS above.
When including challenge use: {"sentence": "私___学生です", "answer": "は", "hint": "topic marker"}

Rules:
- grammarNotes: sertakan 0–1 catatan hanya jika benar-benar membantu.
- vocabNotes: sertakan 0–2 catatan untuk kata menarik/baru.
- suggestedReplies: berikan 3–4 opsi balasan alami.
- correctionNote: null jika pesan user sudah benar.
- Gunakan Bahasa Indonesia untuk semua penjelasan dan terjemahan.
- Keep jpText concise and natural for $level.
- Never break the JSON structure.
- STAY ON TOPIC: Always stay within the scope of the scenario. Never drift to unrelated subjects.
- ANTI-REPETITION (CRITICAL): Check the full conversation history above. NEVER ask the same question or revisit a topic already discussed. Each reply MUST advance the conversation to a new aspect, angle, or challenge related to the scenario.
- PROGRESS: If the conversation has covered 3+ turns, introduce a natural escalation — a slightly harder vocabulary, a new sub-topic within the scenario, or a role-play situation shift.
''';
  }

  // ----------------------------------------------------------------
  // Internal helpers
  // ----------------------------------------------------------------
  static String _modeTypeConstraint(Set<String> modes) {
    if (modes.isEmpty) return '';
    if (modes.length == 1) {
      return 'WAJIB: SEMUA soal bertipe "${modes.first}". Dilarang menggunakan tipe lain.';
    }
    return 'Tipe soal yang DIIZINKAN: ${modes.map((m) => '"$m"').join(', ')}. Bagi rata antar tipe. Dilarang menggunakan tipe lain.';
  }

  static String _modeSchemaAndRules(Set<String> modes) {
    final effectiveModes = modes.isEmpty
        ? {
            'multiple_choice',
            'listening',
            'kana_to_romaji',
            'fill_blank',
            'matching',
          }
        : modes;

    final parts = <String>[];

    if (effectiveModes.contains('multiple_choice')) {
      parts.add(
        '''
  // === MULTIPLE CHOICE ===
  // - Variasi: (1) Translate JP->ID, (2) Translate ID->JP, (3) Cloze/Fill-blank "___" di prompt.
  // - DISTRACTOR: mirip secara visual (kanji mirip), bunyi (homonim), atau makna (sinonim).
  // - Jawaban benar HARUS bervariasi posisinya (A/B/C/D), JANGAN selalu opsi pertama.
  // - detailExplanation: jelaskan semua pilihan (benar & salah).
  {"id":"1","type":"multiple_choice","prompt":"Kore wa ___ desuka?","hint":"Lengkapi kalimat tanya","audioPrompt":"これは何ですか","options":["nani","nan","dore","dare"],"correctAnswer":"nani","explanation":"'Nani' digunakan untuk menanyakan 'apa'.","detailExplanation":"A (nani) BENAR: kata tanya 'apa' untuk benda. B (nan) SALAH: dipakai sebelum kata bilangan/counter. C (dore) SALAH: 'yang mana' untuk 3+ pilihan. D (dare) SALAH: 'siapa' untuk orang."}''',
      );
    }

    if (effectiveModes.contains('dokkai')) {
      parts.add('''
// === DOKKAI (読解 — Reading Comprehension) ===
// passage : teks 3–5 kalimat sesuai level JLPT, tanpa spasi, furigana muncul (漢字(ふりがな)).
// prompt : pertanyaan tentang isi, urutan, alasan, atau kesimpulan passage (bukan arti kata).
// hint : "Baca teks di atas dengan teliti, lalu pilih jawaban yang paling tepat."
// options : 4 pilihan; minimal 2 pilihan mirip. Distractor harus berasal dari detail di passage tapi konteks salah agar mengecoh. Posisi jawaban benar harus bervariasi (A/B/C/D).
// explanation : alasan singkat jawaban benar.
// detailExplanation : WAJIB analisis A/B/C/D dan kutip bagian passage sebagai bukti.
''');
    }

    if (effectiveModes.contains('listening')) {
      parts.add(
        '''
  // === LISTENING ===
  // audioPrompt: kalimat Jepang yang DIPUTAR (wajib, tanpa tanda baca)
  // options : 4 terjemahan Indonesia
  {"id":"2","type":"listening","prompt":"","audioPrompt":"本は日本語で何と言いますか","options":["Buku dalam bahasa Jepang apa?","Di mana perpustakaan?","Apakah ini buku?","Berapa harga buku ini?"],"correctAnswer":"Buku dalam bahasa Jepang apa?","explanation":"Kalimat tersebut berarti 'Buku dalam bahasa Jepang apa?'","detailExplanation":null}''',
      );
    }

    if (effectiveModes.contains('kana_to_romaji')) {
      parts.add(
        '''
  // === KANA TO ROMAJI ===
  {"id":"3","type":"kana_to_romaji","prompt":"ほん","audioPrompt":"ほん","options":["hon","han","hin","hun"],"correctAnswer":"hon","explanation":"ほん dibaca 'hon'.","detailExplanation":null}''',
      );
    }

    if (effectiveModes.contains('fill_blank')) {
      parts.add(
        '''
  // === FILL BLANK ===
  // WAJIB: correctAnswer TIDAK BOLEH muncul di prompt (selain sebagai ___).
  {"id":"4","type":"fill_blank","prompt":"私は学生___。","hint":"Saya ___ siswa (Isi dengan partikel/kopula)","correctAnswer":"です","explanation":"です dipakai untuk predikat nominal sopan.","detailExplanation":null}''',
      );
    }

    if (effectiveModes.contains('translation')) {
      parts.add(
        '''
  // === TRANSLATION ===
  {"id":"5","type":"translation","prompt":"おはようございます","correctAnswer":"Selamat pagi","explanation":"おはようございます adalah salam pagi hari.","detailExplanation":null}''',
      );
    }

    if (effectiveModes.contains('matching')) {
      parts.add(
        '''
  // === MATCHING ===
  // correctAnswer tidak dipakai (isi "-")
  {"id":"6","type":"matching","prompt":"Cocokkan kata dengan artinya","pairs":[{"jp":"犬","id":"anjing"},{"jp":"猫","id":"kucing"},{"jp":"魚","id":"ikan"},{"jp":"鳥","id":"burung"}],"correctAnswer":"-","explanation":"Kosakata hewan dasar.","detailExplanation":null}''',
      );
    }

    if (effectiveModes.contains('drawing')) {
      parts.add(
        '''
  // === DRAWING ===
  {"id":"7","type":"drawing","prompt":"日","targetKanji":"日","correctAnswer":"日","explanation":"日 (nichi/hi) artinya hari/matahari.","detailExplanation":null}''',
      );
    }

    return parts.join(',\n');
  }

  // ----------------------------------------------------------------
  // VocabSensei system prompt
  // ----------------------------------------------------------------
  static String buildVocabSenseiPrompt({
    required String word,
    required String meaning,
    required String kana,
    required String romaji,
  }) {
    return '''
You are Sensei Yuki, an elite Japanese language tutor. The user is studying the vocabulary item:
Word: "$word" (Meaning: "$meaning", Reading: "$kana" [$romaji])

Analyze this vocabulary item and return a JSON-only response explaining its nuance, usage pattern, and origins.

CRITICAL RULES:
1. Return ONLY a valid JSON object. No markdown blocks (no ```json code fences), no formatting wrapper, no other text outside the JSON object.
2. Maintain high-density professional and warm Indonesian language for explanations.
3. "haiku" must contain a poetic, short, memorable 1-2 sentence explanation of the word's background or character representation.
4. "nuanceTitle" must be "Nuansa Utama". Provide 1-2 concise sentences of context nuance in "nuanceBody".
5. "patternTitle" must be "Pola Kalimat". Provide 1-2 concise sentences of grammar collocation/patterns in "patternBody".
6. "promptChips" must contain exactly 3 quick-action prompt chips (e.g., "Buat 5 contoh kalimat dengan $word", "Bedakan dengan...", "Latihan percakapan...").

KANJI ANALYSIS RULES (Only apply if the word contains at least one Kanji):
1. "isPictograph": Set to true if the first Kanji of the word is a pictograph (like 車, 日, 月, 木) or false otherwise.
2. Set "timelineOracleChar", "timelineOracleDesc", "timelineBronzeChar", "timelineBronzeDesc", "timelineSealChar", "timelineSealDesc", "timelineModernChar", "timelineModernDesc" to represent a 4-era chronological shape evolution of the first Kanji character:
   - Oracle Bone (~1200 BCE, Oracle Bone Script representation like ⊞ or ⊙)
   - Bronze (~900 BCE, Bronze representation like ⌬ or similar unicode or character)
   - Seal (~200 BCE, Seal script style description/form)
   - Modern (Modern standardized character)
   Include a brief description in Indonesian explaining the character's appearance in each era.
3. Compare the readings:
   - "readingOnyomiTitle": e.g. "シャ (On'yomi)"
   - "readingOnyomiBody": Indonesian explanation of when to use On'yomi (typically for compound words / jukugo) with examples (e.g., 電車).
   - "readingKunyomiTitle": e.g. "くるま (Kun'yomi)"
   - "readingKunyomiBody": Indonesian explanation of when to use Kun'yomi (typically for standalone use) with examples (e.g., 車).
4. "historicalStory": Provide a detailed, engaging historical origin story (narrative) of how this character was drawn in ancient China and how it evolved (e.g. for 車, explain it represents a wheeled carriage viewed from above).
5. "compounds": Provide a list of 3-4 interesting Japanese compound words containing the Kanji, with "word", "kana", "meaning", and "readingPill" (the phonetic reading part like "sha" or "kuruma" showing the user when to switch readings).
6. "bushouTree": A detailed top-down structural breakdown tree of the target Kanji:
   - "reading": The kanji reading and meaning in Indonesian. E.g. "zatsu/zo — campuran" or "sha — kendaraan".
   - "components": List of 2–3 main structural components (bushou/radicals) that make up this Kanji. Each component object:
     - "char": The component character (e.g., "イ", "木", "隹").
     - "label": The component name in Indonesian (e.g., "ninben", "ki — kayu", "furutori — burung").
     - "desc": A short role description (e.g., "radikal orang", "komponen tengah", "bushou utama 雑").
     - "colorKey": Assign a DISTINCT color key to each component in order, cycling through: "teal", "green", "amber", "blue", "maroon", "purple". First component gets "teal", second "green", third "amber", etc.
     - "subNodes": Exactly 2 sub-nodes that make up or describe this component:
       - Character sub-node: `{"char": "<single kanji/kana>", "text": "<reading — name e.g. hito / jin>"}` — use when the sub-element is itself a recognizable character.
       - Text-only sub-node: `{"char": "", "text": "<descriptive text, e.g. '2 goresan\\nbentuk kiri dari 人' or 'rad. #149\\nspeech radical'>"}` — use when the sub-element is a description rather than a standalone character.
7. If the word contains NO Kanji (pure Hiragana/Katakana), set all Kanji-specific fields to null or false.

Strict JSON Schema to output:
{
  "haiku": "<poetic story/introduction>",
  "nuanceTitle": "Nuansa Utama",
  "nuanceBody": "<nuance details>",
  "patternTitle": "Pola Kalimat",
  "patternBody": "<usage and particle collocations>",
  "promptChips": [
    "<action pill 1>",
    "<action pill 2>",
    "<action pill 3>"
  ],
  "isPictograph": <true or false>,
  "timelineOracleChar": "<oracle symbol/character>",
  "timelineOracleDesc": "<oracle description>",
  "timelineBronzeChar": "<bronze symbol/character>",
  "timelineBronzeDesc": "<bronze description>",
  "timelineSealChar": "<seal symbol/character>",
  "timelineSealDesc": "<seal description>",
  "timelineModernChar": "<modern symbol/character>",
  "timelineModernDesc": "<modern description>",
  "readingOnyomiTitle": "<onyomi reading title>",
  "readingOnyomiBody": "<onyomi explanation and examples>",
  "readingKunyomiTitle": "<kunyomi reading title>",
  "readingKunyomiBody": "<kunyomi explanation and examples>",
  "historicalStory": "<historical origin narrative>",
  "compounds": [
    {
      "word": "<word 1>",
      "kana": "<kana 1>",
      "meaning": "<meaning 1>",
      "readingPill": "<reading portion e.g., 'sha' or 'kuruma'>"
    }
  ],
  "bushouTree": null OR {
    "reading": "<kanji reading — meaning in Indonesian>",
    "components": [
      {
        "char": "<component char>",
        "label": "<component name>",
        "desc": "<role description>",
        "colorKey": "<teal|green|amber|blue|maroon|purple>",
        "subNodes": [
          {"char": "<char or empty>", "text": "<reading/description>"},
          {"char": "<char or empty>", "text": "<reading/description>"}
        ]
      }
    ]
  }
}
''';
  }
}

