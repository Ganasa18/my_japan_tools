const fs = require('fs');
const path = require('path');

const dataDir = path.join('assets', 'data');
const minExamples = 10;

main().catch((error) => {
  console.error(error);
  process.exit(1);
});

async function main() {
  const vocabularyFiles = listVocabularyFiles();
  const vocabulary = readVocabulary(vocabularyFiles);
  const n4Kanji = readJson(path.join(dataDir, 'kanji_mnemonics_n4.json'));
  const existingKeys = new Set(vocabulary.map(vocabKey));
  const additions = [];

  for (const entry of n4Kanji) {
    const kanji = entry.kanji;
    let count = countExamples(vocabulary.concat(additions), kanji);
    if (count >= minExamples) continue;

    const commonCandidates = await fetchJishoWords(`${kanji} #common`);
    const fallbackCandidates = count + commonCandidates.length < minExamples
      ? await fetchJishoWords(kanji)
      : [];
    const candidates = [...commonCandidates, ...fallbackCandidates];

    for (const candidate of candidates) {
      if (count >= minExamples) break;
      const item = toVocab(candidate, kanji);
      if (!item) continue;

      const key = vocabKey(item);
      if (existingKeys.has(key)) continue;
      existingKeys.add(key);
      additions.push(item);
      count += 1;
    }

    if (count < minExamples) {
      console.warn(`${kanji}: only ${count}/${minExamples} examples after Jisho candidates`);
    }
  }

  if (additions.length === 0) {
    console.log('No N4 additions needed.');
    return;
  }

  const lastFile = vocabularyFiles[vocabularyFiles.length - 1];
  const lastPath = path.join(dataDir, lastFile);
  const lastData = readJson(lastPath);
  lastData.push(...additions);
  fs.writeFileSync(lastPath, JSON.stringify(lastData, null, 2));

  console.log(`Added ${additions.length} N4 common kotoba examples to ${lastFile}.`);
}

function listVocabularyFiles() {
  return fs
    .readdirSync(dataDir)
    .filter((file) => /^vocabulary\d+\.json$/.test(file))
    .sort((a, b) => a.localeCompare(b, undefined, { numeric: true }));
}

function readVocabulary(files) {
  return files.flatMap((file) => readJson(path.join(dataDir, file)));
}

function readJson(filePath) {
  return JSON.parse(fs.readFileSync(filePath, 'utf8'));
}

async function fetchJishoWords(keyword) {
  const url = `https://jisho.org/api/v1/search/words?keyword=${encodeURIComponent(keyword)}`;
  const response = await fetch(url, {
    headers: { accept: 'application/json' },
  });
  if (!response.ok) {
    throw new Error(`Jisho request failed ${response.status}: ${keyword}`);
  }

  const body = await response.json();
  return Array.isArray(body.data) ? body.data : [];
}

function toVocab(candidate, targetKanji) {
  const japanese = firstJapanese(candidate, targetKanji);
  if (!japanese) return null;

  const word = japanese.word || japanese.reading;
  const reading = japanese.reading || word;
  if (!word || !word.includes(targetKanji)) return null;

  const sense = Array.isArray(candidate.senses) ? candidate.senses[0] : null;
  const definitions = sense?.english_definitions || [];
  const meaning = definitions.slice(0, 3).join(' / ');
  if (!meaning) return null;

  return {
    kanji: word,
    kana: reading,
    romaji: kanaToRomaji(reading),
    meaning_id: meaning,
    onyomi: null,
    kunyomi: null,
    jlpt_level: 'N4',
    category: 'kotoba',
    example_sentence_jp: `${word}を使います。`,
    example_sentence_id: `Menggunakan kata ${word}.`,
    frequency: candidate.is_common ? 650 : 500,
  };
}

function firstJapanese(candidate, targetKanji) {
  if (!Array.isArray(candidate.japanese)) return null;
  return (
    candidate.japanese.find((item) => String(item.word || '').includes(targetKanji)) ||
    candidate.japanese.find((item) => String(item.reading || '').includes(targetKanji))
  );
}

function countExamples(items, kanji) {
  return items.filter(
    (item) =>
      String(item.kanji || '').includes(kanji) ||
      String(item.example_sentence_jp || '').includes(kanji),
  ).length;
}

function vocabKey(item) {
  return [
    item.kanji || '',
    item.kana || '',
    String(item.romaji || '').toLowerCase(),
    String(item.meaning_id || '').toLowerCase(),
  ].join('|');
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

    if (doubleNext && /^[bcdfghjklmnpqrstvwxyz]/.test(roma)) {
      output += roma[0];
    }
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
