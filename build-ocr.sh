#!/usr/bin/env bash
set -euo pipefail
mkdir -p site/ocr/{core,lang}
cp index.html app.js prescription.js sw.js manifest.json icon.png site/
npm install --no-save --ignore-scripts tesseract.js@6.0.1 tesseract.js-core@6.0.0
cp node_modules/tesseract.js/dist/{tesseract.min.js,worker.min.js} site/ocr/
cp node_modules/tesseract.js-core/*.wasm* site/ocr/core/
for lang in vie eng; do
 curl -fL --retry 3 "https://raw.githubusercontent.com/tesseract-ocr/tessdata_fast/4.1.0/${lang}.traineddata" -o "site/ocr/lang/${lang}.traineddata"
done
python3 - <<'PY'
from pathlib import Path
import json
p=Path('site/sw.js');s=p.read_text();assets=['./'+str(x.relative_to('site')) for x in Path('site/ocr').rglob('*') if x.is_file()];s=s.replace("'./icon.png'","'./icon.png',"+','.join(json.dumps(x) for x in assets));p.write_text(s)
PY
