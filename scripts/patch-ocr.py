from pathlib import Path
p = Path('index.html')
s = p.read_text(encoding='utf-8')
old = "for(const src of ['https://<scrubbed-url-domain>/npm/tesseract.js@5/dist/tesseract.min.js','https://<scrubbed-url-domain>/tesseract.js@5/dist/tesseract.min.js'])"
new = "for(const src of ['./ocr/tesseract.min.js'])"
assert old in s, 'OCR script loader not found; do not modify the application'
s = s.replace(old, new, 1)
old = 'const config={logger:m=>'
new = "const config={workerPath:new URL('./ocr/worker.min.js',location.href).href,langPath:new URL('./ocr/lang/',location.href).href,corePath:new URL('./ocr/core/',location.href).href,logger:m=>"
assert old in s, 'Worker config not found'
s = s.replace(old, new, 1)
old = "try{worker=await timeout(Tesseract.createWorker('fra',1,config),45000)}catch(e){$('status').textContent='Modèle français indisponible. Essai du modèle alternatif...';worker=await timeout(Tesseract.createWorker('eng',1,{...config,cacheMethod:'none'}),45000)}"
new = "worker=await timeout(Tesseract.createWorker('fra',1,config),90000)"
assert old in s, 'Language fallback not found'
s = s.replace(old, new, 1)
s = s.replace('Connexion Internet nécessaire au premier chargement de la reconnaissance.', 'Le moteur OCR est hébergé sur ce site. Une connexion est nécessaire pour charger la page et ses fichiers.', 1)
assert "./ocr/tesseract.min.js" in s and "./ocr/lang/" in s
p.write_text(s, encoding='utf-8')
print('OCR patched to local paths')
