async function(words){
var out = { urlz: location.href, titl: document.title, dbzz: [], hitz: '', qrco: false, wpkz: [] };
try { var dbs = await indexedDB.databases(); out.dbzz = dbs.map(function(d) { return String(d.name) + '@' + String(d.version); }); } catch (e) {}
var box = ''; var els = document.querySelectorAll('[role=dialog],[role=alertdialog],[class*=modal],[class*=popup]'); for (var i = 0; i < els.length && i < 20; i++) box += ' ' + (els[i].innerText || '');
var bt = document.body ? String(document.body.innerText || '') : ''; if (bt.length > 600) bt = '';
var hay = (document.title + ' ' + box + ' ' + bt).toLowerCase();
for (var j = 0; j < words.length; j++) { if (hay.indexOf(String(words[j]).toLowerCase()) >= 0) { out.hitz = String(words[j]); break; } }
out.wpkz = Object.keys(window).filter(function(k) { return /webpack|chunk|jsonp|^__/i.test(k); }).slice(0, 40); out.qrco = !!document.querySelector('[class*=qrcode],[class*=qr-code],canvas[class*=qr],[aria-label*="QR"]');
return JSON.stringify(out);
}
