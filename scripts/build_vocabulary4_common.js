const fs = require('fs');
const path = require('path');

const dataDir = path.join('assets', 'data');
const csvPath = path.join(process.env.TEMP || process.env.TMP || '.', 'adsonant_japanese_1000.csv');
const wikiPath = path.join(process.env.TEMP || process.env.TMP || '.', 'wiktionary_ja_5000_raw.txt');
const outputPath = path.join(dataDir, 'vocabulary4.json');
const targetCount = 1000;

main().catch((error) => {
  console.error(error);
  process.exit(1);
});

async function main() {
  const originalVocabulary4 = readJson(outputPath);
  const existing = readExistingKeys();
  const candidates = mergeCandidates([
    ...readAdsonantCsv(csvPath),
    ...readWiktionaryRaw(wikiPath),
  ]);

  const additions = [];
  const used = new Set(existing);

  for (const candidate of candidates) {
    if (additions.length >= targetCount) break;
    const enriched = await enrichCandidate(candidate);
    if (!enriched) continue;

    const key = vocabKey(enriched.word, enriched.kana);
    if (used.has(key)) continue;
    used.add(key);

    additions.push(toVocab(enriched, additions.length));
  }

  if (additions.length !== targetCount) {
    throw new Error(`Only built ${additions.length}/${targetCount} entries.`);
  }

  fs.writeFileSync(outputPath, JSON.stringify(additions, null, 2), 'utf8');
  console.log(
    [
      `old_vocabulary4=${originalVocabulary4.length}`,
      `candidates=${candidates.length}`,
      `new_vocabulary4=${additions.length}`,
      `duplicates_removed=${originalVocabulary4.length}`,
    ].join(' '),
  );
}

function readExistingKeys() {
  const keys = new Set();
  for (const file of ['vocabulary1.json', 'vocabulary2.json', 'vocabulary3.json', 'vocabulary4.json']) {
    for (const item of readJson(path.join(dataDir, file))) {
      keys.add(vocabKey(item.kanji || item.kana, item.kana));
    }
  }
  return keys;
}

function readJson(filePath) {
  return JSON.parse(fs.readFileSync(filePath, 'utf8'));
}

function readAdsonantCsv(filePath) {
  const lines = fs.readFileSync(filePath, 'utf8').trim().split(/\r?\n/).slice(1);
  return lines
    .map((line) => {
      const match = line.match(/^(\d+),([^,]*),([^,]*),(.*)$/);
      if (!match) return null;
      return {
        rank: Number(match[1]),
        word: match[2].trim(),
        kana: match[3].trim(),
        meaning: cleanupMeaning(match[4]),
        source: 'adsonant',
      };
    })
    .filter(Boolean);
}

function readWiktionaryRaw(filePath) {
  return fs.readFileSync(filePath, 'utf8')
    .split(/\r?\n/)
    .map((line) => {
      const match = line.match(/^\|(\d+)\s*\|\|\s*(.*?)\s*\|\|\s*(.*?)\s*$/);
      if (!match) return null;

      const rank = Number(match[1]);
      const words = [...match[2].matchAll(/\{\{l\|ja\|([^}|]+)(?:\|[^}]*)?\}\}/g)].map((item) => item[1]);
      if (words.length === 0) return null;

      const word = words[0].trim();
      const explicitReading = match[2].match(/】/) && words[1] ? words[1].trim() : null;
      return {
        rank: 1000 + rank,
        word,
        kana: explicitReading || (isKanaOnly(word) ? word : null),
        meaning: cleanupMeaning(match[3]),
        source: 'wiktionary',
      };
    })
    .filter(Boolean);
}

function mergeCandidates(candidates) {
  const byKey = new Map();
  for (const candidate of candidates) {
    if (!candidate.word || candidate.word.length > 12) continue;
    if (/^[0-9０-９]+$/.test(candidate.word)) continue;
    const key = candidate.word;
    const current = byKey.get(key);
    if (!current || candidate.rank < current.rank) byKey.set(key, candidate);
  }
  return [...byKey.values()].sort((a, b) => a.rank - b.rank);
}

async function enrichCandidate(candidate) {
  if (candidate.kana && candidate.meaning) return candidate;

  const jisho = await fetchJisho(candidate.word);
  if (!jisho) return candidate.kana ? candidate : null;

  return {
    ...candidate,
    kana: candidate.kana || jisho.kana,
    meaning: candidate.meaning || jisho.meaning,
  };
}

async function fetchJisho(word) {
  const url = `https://jisho.org/api/v1/search/words?keyword=${encodeURIComponent(word)}`;
  const response = await fetch(url, { headers: { accept: 'application/json' } });
  if (!response.ok) return null;

  const body = await response.json();
  const data = Array.isArray(body.data) ? body.data : [];
  const exact = data.find((entry) =>
    Array.isArray(entry.japanese) &&
    entry.japanese.some((jp) => jp.word === word || jp.reading === word),
  ) || data[0];
  if (!exact || !Array.isArray(exact.japanese)) return null;

  const japanese = exact.japanese.find((jp) => jp.word === word || jp.reading === word) || exact.japanese[0];
  const kana = japanese.reading || japanese.word;
  const sense = Array.isArray(exact.senses) ? exact.senses[0] : null;
  const meaning = cleanupMeaning((sense?.english_definitions || []).slice(0, 3).join(' / '));
  return kana && meaning ? { kana, meaning } : null;
}

function toVocab(candidate, index) {
  const word = candidate.word;
  const kana = candidate.kana || word;
  return {
    kanji: word,
    kana,
    romaji: kanaToRomaji(kana),
    meaning_id: candidate.meaning,
    onyomi: null,
    kunyomi: null,
    jlpt_level: 'common',
    category: 'kotoba',
    example_sentence_jp: `${word}を使います。`,
    example_sentence_id: `Menggunakan kata ${word}.`,
    frequency: targetCount - index,
  };
}

function vocabKey(word, kana) {
  return `${normalize(word)}|${normalize(kana)}`;
}

function normalize(value) {
  return String(value || '').trim();
}

function cleanupMeaning(value) {
  return String(value || '')
    .replace(/\{\{[^}]+\}\}/g, '')
    .replace(/\[\[|\]\]/g, '')
    .replace(/'{2,}/g, '')
    .replace(/&nbsp;/g, ' ')
    .replace(/^(adn|adv|aux|conj|cp|i-adj|interj|n|na-adj|num|p|p\. case|p\. conj|p\. disc|prefix|pron|suffix|v)\.\s*/i, '')
    .replace(/\s+/g, ' ')
    .trim()
    .slice(0, 120);
}

function isKanaOnly(value) {
  return /^[ぁ-ゖァ-ヺー]+$/.test(value);
}

function kanaToRomaji(input) {
  const normalized = toHiragana(input);
  let output = '';
  let doubleNext = false;

  for (let index = 0; index < normalized.length; index++) {
    const char = normalized[index];
    const next = normalized[index + 1];

    if (char === 'っ') {
      doubleNext = true;
      continue;
    }
    if (char === 'ー') {
      output += output.slice(-1);
      continue;
    }

    const pair = char + (next || '');
    let roma = digraphs[pair];
    if (roma) {
      index += 1;
    } else {
      roma = kana[char] || char;
    }

    if (doubleNext && /^[bcdfghjklmnpqrstvwxyz]/.test(roma)) output += roma[0];
    output += roma;
    doubleNext = false;
  }

  return output;
}

function toHiragana(input) {
  return String(input).replace(/[ァ-ン]/g, (char) =>
    String.fromCharCode(char.charCodeAt(0) - 0x60),
  );
}

const digraphs = {
  きゃ: 'kya', きゅ: 'kyu', きょ: 'kyo',
  しゃ: 'sha', しゅ: 'shu', しょ: 'sho',
  ちゃ: 'cha', ちゅ: 'chu', ちょ: 'cho',
  にゃ: 'nya', にゅ: 'nyu', にょ: 'nyo',
  ひゃ: 'hya', ひゅ: 'hyu', ひょ: 'hyo',
  みゃ: 'mya', みゅ: 'myu', みょ: 'myo',
  りゃ: 'rya', りゅ: 'ryu', りょ: 'ryo',
  ぎゃ: 'gya', ぎゅ: 'gyu', ぎょ: 'gyo',
  じゃ: 'ja', じゅ: 'ju', じょ: 'jo',
  ぢゃ: 'ja', ぢゅ: 'ju', ぢょ: 'jo',
  びゃ: 'bya', びゅ: 'byu', びょ: 'byo',
  ぴゃ: 'pya', ぴゅ: 'pyu', ぴょ: 'pyo',
};

const kana = {
  あ: 'a', い: 'i', う: 'u', え: 'e', お: 'o',
  か: 'ka', き: 'ki', く: 'ku', け: 'ke', こ: 'ko',
  さ: 'sa', し: 'shi', す: 'su', せ: 'se', そ: 'so',
  た: 'ta', ち: 'chi', つ: 'tsu', て: 'te', と: 'to',
  な: 'na', に: 'ni', ぬ: 'nu', ね: 'ne', の: 'no',
  は: 'ha', ひ: 'hi', ふ: 'fu', へ: 'he', ほ: 'ho',
  ま: 'ma', み: 'mi', む: 'mu', め: 'me', も: 'mo',
  や: 'ya', ゆ: 'yu', よ: 'yo',
  ら: 'ra', り: 'ri', る: 'ru', れ: 're', ろ: 'ro',
  わ: 'wa', を: 'wo', ん: 'n',
  が: 'ga', ぎ: 'gi', ぐ: 'gu', げ: 'ge', ご: 'go',
  ざ: 'za', じ: 'ji', ず: 'zu', ぜ: 'ze', ぞ: 'zo',
  だ: 'da', ぢ: 'ji', づ: 'zu', で: 'de', ど: 'do',
  ば: 'ba', び: 'bi', ぶ: 'bu', べ: 'be', ぼ: 'bo',
  ぱ: 'pa', ぴ: 'pi', ぷ: 'pu', ぺ: 'pe', ぽ: 'po',
  ゔ: 'vu',
};
