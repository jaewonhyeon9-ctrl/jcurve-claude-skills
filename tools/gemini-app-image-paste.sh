#!/bin/bash
# 제미나이 앱(구독) 이미지 생성 — ego lite 브라우저(ego-browser CLI)로 조작, 결제 없음.
# 제미나이 앱 이미지 생성 — 참고 이미지를 붙여넣기(paste) 이벤트로 올린다(파일 선택 창 방식이 깨져서 대체).
# 사용: app-image-paste.sh 저장.png "지시문" [참고이미지 ...]
set -e
OUT="$(python3 -c 'import os,sys;print(os.path.abspath(sys.argv[1]))' "$1")"; PROMPT="$2"; shift 2
mkdir -p "$(dirname "$OUT")"
REFS=$(python3 -c 'import json,os,sys;print(json.dumps([os.path.abspath(p) for p in sys.argv[1:]]))' "$@")
P=$(python3 -c 'import json,sys;print(json.dumps(sys.argv[1]))' "$PROMPT")
O=$(python3 -c 'import json,sys;print(json.dumps(sys.argv[1]))' "$OUT")
ego-browser nodejs <<JS
const refs=$REFS, prompt=$P, out=$O;
const fs = await import("node:fs/promises");
const task = await taskSpace("제미나이 만화 $(date +%s)$RANDOM");
try {
  const page = task.page("p1");
  await page.goto("https://gemini.google.com/app",{timeout:40000});
  await page.waitForSelector('loc=css:.ql-editor',{timeout:25000});
  await page.waitForTimeout(1500);
  if(refs.length){
    const files=[];
    for(const r of refs){ const b=await fs.readFile(r); files.push({name:r.split('/').pop(), type: r.match(/\.jpe?g$/i)?'image/jpeg':'image/png', b64:b.toString('base64')}); }
    await page.evaluate((files)=>{
      const dt=new DataTransfer();
      for(const f of files){ const bin=atob(f.b64); const u=new Uint8Array(bin.length); for(let i=0;i<bin.length;i++)u[i]=bin.charCodeAt(i); dt.items.add(new File([u],f.name,{type:f.type})); }
      const ed=document.querySelector('.ql-editor'); ed.focus();
      ed.dispatchEvent(new ClipboardEvent('paste',{clipboardData:dt,bubbles:true,cancelable:true}));
    }, files);
    for(let i=0;i<20;i++){ await page.waitForTimeout(1500);
      const n=await page.evaluate(()=>document.querySelectorAll('uploader-file-preview, .file-preview-container img, [data-test-id="image-preview"]').length);
      if(n>=refs.length) break; }
    await page.waitForTimeout(3000);
  }
  await page.evaluate(()=>{document.querySelector('.ql-editor').focus();});
  await page.keyboard.insertText(prompt);
  await page.waitForTimeout(800);
  await page.keyboard.press("Enter");
  let ok=false;
  for(let i=0;i<75;i++){ await page.waitForTimeout(4000);
    ok = await page.evaluate(()=>!!document.querySelector('generated-image img.loaded'));
    if(ok) break; }
  if(!ok){ console.log("FAIL", (await page.evaluate(()=>document.querySelector('model-response')?.innerText||'')).slice(0,300)); }
  else {
    await page.waitForTimeout(2500);
    const b64 = await page.evaluate(()=>{const im=[...document.querySelectorAll('generated-image img.loaded')].pop(); const c=document.createElement('canvas'); c.width=im.naturalWidth; c.height=im.naturalHeight; c.getContext('2d').drawImage(im,0,0); return c.toDataURL('image/png').split(',')[1];});
    await fs.writeFile(out, Buffer.from(b64,"base64"));
    console.log("OK", out);
  }
} finally { await task.finish({ keep: [] }); }
JS
