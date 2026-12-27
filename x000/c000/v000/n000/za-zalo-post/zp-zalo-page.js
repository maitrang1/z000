function(func, argz){
var D = document;
function seen(el) { if (!el) return false; var r = el.getBoundingClientRect(); return r.width > 0 && r.height > 0; }
function nrm(s) { return String(s || "").replace(/[\u200b\ufeff]/g, "").replace(/[\s\u00a0]+/g, " ").trim().normalize(); }
var F = {};
F.stat = function(wrds) {
var box = ''; var els = D.querySelectorAll('[role=dialog],[role=alertdialog],[class*=modal],[class*=popup]'); for (var i = 0; i < els.length && i < 20; i++) box += ' ' + (els[i].innerText || '');
var bt = D.body ? String(D.body.innerText || '') : ''; if (bt.length > 600) bt = '';
var hay = (D.title + ' ' + box + ' ' + bt).toLowerCase(); var hitz = '';
for (var j = 0; j < wrds.length; j++) { if (hay.indexOf(String(wrds[j]).toLowerCase()) >= 0) { hitz = String(wrds[j]); break; } }
return { read: !!D.querySelector('#contact-search-input'), qrco: !!D.querySelector('[class*=qrcode],[class*=qr-code],canvas[class*=qr]'), hitz: hitz };
};
F.rect = function(sel) { var el = D.querySelector(sel); if (!seen(el)) return { okay: false }; var r = el.getBoundingClientRect(); return { okay: true, posx: r.x + r.width / 2, posy: r.y + r.height / 2 }; };
function fold(s) { return nrm(s).normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/[đĐ]/g, "d").toLowerCase(); }
function mid(el) { if (!seen(el)) return { okay: false }; el.scrollIntoView({ block: "center" }); var r = el.getBoundingClientRect(); return { okay: true, posx: r.x + r.width / 2, posy: r.y + r.height / 2 }; }
function rows() { return [].filter.call(D.querySelectorAll("[id^=friend-item-],[id^=group-item-]"), seen); }
function leaf(rexp) { return [].filter.call(D.querySelectorAll("div,span,a,button"), function(e) { return e.children.length === 0 && seen(e) && rexp.test(nrm(e.textContent)); })[0]; }
F.seek = function(word) { var want = fold(word); var out = []; rows().forEach(function(e) { var t = e.querySelector(".conv-item-title__name"); if (!t) return; var got = fold(t.textContent); if (got.indexOf(want) >= 0) out.push({ iden: e.id, name: nrm(t.textContent), full: got === want }); }); return out; };
F.tabz = function() { var el = leaf(/^(Liên hệ|Contacts)$/); return el ? mid(el) : { okay: false }; };
F.more = function() { var el = leaf(/^(Xem tất cả (nhóm|liên hệ|cá nhân|bạn)|See all (groups|contacts|friends))/i); return el ? mid(el) : { okay: false }; };
F.roll = function(top) { var e = rows()[0]; while (e && !(e.scrollHeight > e.clientHeight + 20 && /auto|scroll/.test(getComputedStyle(e).overflowY))) e = e.parentElement; if (!e) return { okay: false }; var was = e.scrollTop; e.scrollTop = top ? 0 : was + e.clientHeight * 0.8; return { okay: top || e.scrollTop > was + 1 }; };
F.item = function(iden) { var el = D.getElementById(iden); return el ? mid(el) : { okay: false }; };
F.view = function() {
var t = D.querySelector("#header .header-title"); var b = D.querySelector("#richInput");
var mine = [].filter.call(D.querySelectorAll("#messageViewContainer [id^=bb_msg_id_]"), function(e) { return e.closest(".message-wrapper--me") || e.querySelector(".message-wrapper--me"); });
var imgs = [], msgs = [];
mine.forEach(function(e) { [].forEach.call(e.querySelectorAll("[id^=img-]"), function(i) { if (imgs.indexOf(i.id) < 0) imgs.push(i.id); }); msgs.push({ iden: e.id, text: String(e.innerText || "") }); });
var s = D.querySelectorAll("#messageViewContainer .bubble-message-status");
var mark = s.length ? String(s[s.length - 1].innerText || "").trim() : ""; var last = mine[mine.length - 1];
if (!mark && last && [].some.call(D.querySelectorAll("#messageViewContainer .seen-msg-stt__preview-item"), function(e) { return last.contains(e) || (last.compareDocumentPosition(e) & Node.DOCUMENT_POSITION_FOLLOWING); })) mark = "Đã xem";
return { titl: t ? nrm(t.textContent) : "", draf: b ? String(b.innerText || "") : "", mark: mark, imgs: imgs, msgs: msgs };
};
F.paste = function(text) { var b = D.querySelector("#richInput"); if (!b) return { okay: false }; b.focus(); var dt = new DataTransfer(); dt.setData("text/plain", text); b.dispatchEvent(new ClipboardEvent("paste", { clipboardData: dt, bubbles: true, cancelable: true })); return { okay: true }; };
F.norm = function(name) { return nrm(name); };
F.prob = function() {
function desc(e) { var at = []; for (var i = 0; i < e.attributes.length; i++) { var a = e.attributes[i]; if (/^(id|type|accept|multiple|contenteditable|data-id|data-translate-inner|data-translate-placeholder|role)$/.test(a.name)) at.push(a.name + '=' + a.value.replace(/\d{4,}/g, 'N').slice(0, 60)); } return e.tagName.toLowerCase() + ' .' + String(e.className && e.className.baseVal === undefined ? e.className : '').slice(0, 80) + ' ' + at.join(' ') + (seen(e) ? '' : ' (hidden)'); }
var out = {};
out.inputs = [].map.call(D.querySelectorAll('input,textarea,[contenteditable]'), desc).slice(0, 40);
out.ids = [].map.call(D.querySelectorAll('[id]'), function(e) { return e.id.replace(/\d{4,}/g, 'N').slice(0, 50); }).filter(function(v, i, a) { return a.indexOf(v) === i; }).slice(0, 150);
var cls = {}; [].forEach.call(D.querySelectorAll('[class]'), function(e) { String(e.getAttribute('class')).split(/\s+/).forEach(function(c) { if (/conv|header|title|search|chat|msg|message|send|attach|status|input|item/i.test(c)) cls[c] = (cls[c] || 0) + 1; }); }); out.cls = Object.keys(cls).slice(0, 250).map(function(c) { return c + ':' + cls[c]; });
return out;
};
var out = F[func](argz); return typeof out === "string" ? out : JSON.stringify(out);
}
