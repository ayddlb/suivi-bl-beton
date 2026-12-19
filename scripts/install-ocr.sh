#!/usr/bin/env bash
set -euo pipefail
mkdir -p ocr/core ocr/lang
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
npm pack tesseract.js@5.1.1 --pack-destination "$TMP" --silent
npm pack tesseract.js-core@5.1.1 --pack-destination "$TMP" --silent
npm pack @tesseract.js-data/fra@1.0.0 --pack-destination "$TMP" --silent
mkdir -p "$TMP/js" "$TMP/core" "$TMP/fra"
tar -xzf "$TMP/tesseract.js-5.1.1.tgz" -C "$TMP/js"
tar -xzf "$TMP/tesseract.js-core-5.1.1.tgz" -C "$TMP/core"
tar -xzf "$TMP/tesseract.js-data-fra-1.0.0.tgz" -C "$TMP/fra"
cp "$TMP/js/package/dist/tesseract.min.js" ocr/
cp "$TMP/js/package/dist/worker.min.js" ocr/
cp "$TMP/core/package/"tesseract-core*.wasm* ocr/core/
cp "$TMP/fra/package/4.0.0/fra.traineddata.gz" ocr/lang/
echo 'OCR files prepared:'
du -h ocr/tesseract.min.js ocr/worker.min.js ocr/core/* ocr/lang/*
