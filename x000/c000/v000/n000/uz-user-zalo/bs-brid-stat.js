async function(words){
var box = ''; var els = document.querySelectorAll('[role=dialog],[role=alertdialog],[class*=modal],[class*=popup]'); for (var i = 0; i < els.length && i < 20; i++) box += ' ' + (els[i].innerText || '');
var bt = document.body ? String(document.body.innerText || '') : ''; if (bt.length > 600) bt = '';
var hay = (document.title + ' ' + box + ' ' + bt).toLowerCase(); var hitz = '';
for (var j = 0; j < words.length; j++) { if (hay.indexOf(String(words[j]).toLowerCase()) >= 0) { hitz = String(words[j]); break; } }
return JSON.stringify({ hitz: hitz, qrco: !!document.querySelector('[class*=qrcode],[class*=qr-code],canvas[class*=qr],[aria-label*="QR"]') });
}
