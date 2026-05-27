const fs = require('fs');
const path = require('path');

const dataDir = path.join('assets', 'data');
const maxLinesPerChunk = 10000;

const vocabularyFiles = fs
  .readdirSync(dataDir)
  .filter((file) => /^vocabulary\d+\.json$/.test(file))
  .sort((a, b) => a.localeCompare(b, undefined, { numeric: true }));

const existingData = vocabularyFiles.flatMap((file) =>
  readJsonArray(path.join(dataDir, file)).map((item) => ({
    item,
    fileNumber: Number(file.match(/^vocabulary(\d+)\.json$/)[1]),
  })),
);
const mergedData = mergeUniqueVocab(existingData);
const chunks = splitByLineCount(mergedData, maxLinesPerChunk);

for (const file of vocabularyFiles) {
  fs.unlinkSync(path.join(dataDir, file));
}

chunks.forEach((chunk, index) => {
  fs.writeFileSync(
    path.join(dataDir, `vocabulary${index + 1}.json`),
    JSON.stringify(chunk, null, 2),
  );
});

console.log(
  [
    `input=${existingData.length}`,
    `unique=${mergedData.length}`,
    `removed_duplicates=${existingData.length - mergedData.length}`,
    `chunks=${chunks.length}`,
  ].join(' '),
);

function readJsonArray(filePath) {
  const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
  if (!Array.isArray(data)) {
    throw new Error(`${filePath} must contain a JSON array`);
  }
  return data;
}

function mergeUniqueVocab(inputItems) {
  const merged = new Map();

  inputItems.forEach(({ item, fileNumber }) => {
    const normalized = normalizeVocab(item);
    const key = vocabKey(normalized);
    const current = merged.get(key);

    if (!current || shouldReplace(current, normalized, fileNumber)) {
      merged.set(key, { item: normalized, fileNumber });
    }
  });

  return [...merged.values()].map((entry) => entry.item);
}

function normalizeVocab(item) {
  return {
    kanji: normalizeNullableString(item.kanji),
    kana: normalizeString(item.kana),
    romaji: normalizeString(item.romaji).toLowerCase(),
    meaning_id: normalizeString(item.meaning_id),
    onyomi: normalizeNullableString(item.onyomi),
    kunyomi: normalizeNullableString(item.kunyomi),
    jlpt_level: normalizeNullableString(item.jlpt_level),
    category: normalizeString(item.category || 'kotoba'),
    example_sentence_jp: normalizeNullableString(item.example_sentence_jp),
    example_sentence_id: normalizeNullableString(item.example_sentence_id),
    ...(item.frequency == null ? {} : { frequency: Number(item.frequency) || 0 }),
  };
}

function vocabKey(item) {
  return [
    item.kanji || '',
    item.kana,
    item.romaji,
    item.meaning_id.toLowerCase(),
  ].join('|');
}

function shouldReplace(current, nextItem, nextFileNumber) {
  const currentFrequency = Number(current.item.frequency) || 0;
  const nextFrequency = Number(nextItem.frequency) || 0;
  if (nextFrequency !== currentFrequency) return nextFrequency > currentFrequency;
  return nextFileNumber >= current.fileNumber;
}

function splitByLineCount(items, maxLines) {
  const chunks = [];
  let currentChunk = [];

  for (const item of items) {
    const nextChunk = [...currentChunk, item];
    const nextLineCount = JSON.stringify(nextChunk, null, 2).split(/\r?\n/).length;

    if (currentChunk.length > 0 && nextLineCount > maxLines) {
      chunks.push(currentChunk);
      currentChunk = [item];
    } else {
      currentChunk = nextChunk;
    }
  }

  if (currentChunk.length > 0) chunks.push(currentChunk);
  return chunks;
}

function normalizeString(value) {
  return String(value ?? '').trim();
}

function normalizeNullableString(value) {
  const normalized = normalizeString(value);
  return normalized.length === 0 ? null : normalized;
}
