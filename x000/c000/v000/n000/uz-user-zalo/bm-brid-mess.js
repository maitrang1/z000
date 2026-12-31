async function(conv, since, maxz, till){
var R = window.__zgrd; if (!R || !R.ok) return '{"okay":false}';
var K = { 2: 'photo', 11: 'photo', 3: 'voice', 4: 'sticker', 13: 'sticker', 5: 'doodle', 6: 'link', 7: 'gif', 17: 'place', 18: 'video', 19: 'file', 20: 'recalled', '-27': 'recalled', 21: 'card', 23: 'folder', 25: 'card', 26: 'poll', 27: 'card', 52: 'card', 53: 'card', 601: 'call' };
function sz(v) { return typeof v === 'string' ? v : ''; }
function nm(u) { try { return String(R.H.names.getDName(u) || ''); } catch (e) { return ''; } }
function urlOf(x) { var m = x.message; if (!m || typeof m !== 'object' || Array.isArray(m)) return ''; if ((K[x.msgType] === 'sticker') && /^\d+$/.test(String(m.id))) return 'https://zalo-api.zadn.vn/api/emoticon/sticker/webpc?eid=' + m.id + '&size=130'; var p = m.params; if (typeof p === 'string') { try { p = JSON.parse(p); } catch (e) { p = {}; } } p = p || {}; var u = m.oriUrl || m.hdUrl || m.href || m.normalUrl || p.hd || p.rawUrl; return typeof u === 'string' && u.indexOf('https://') === 0 && u.length <= 2000 ? u : ''; }
function textOf(x) { var m = x.message; var t = ''; if (typeof m === 'string') t = m; else if (Array.isArray(m)) t = sz(m[0] && m[0].title); else if (m && typeof m === 'object') { t = sz(m.title) || sz(m.description); if (!t && typeof m.params === 'string') { try { var cm = JSON.parse(m.params).customMsg; if (cm && cm.msg) t = sz(cm.msg.vi) || sz(cm.msg.en); } catch (e) {} } } if (!t) t = '[' + (K[x.msgType] || 'other') + ']'; return Array.from(t).slice(0, 8000).join(''); }
var out = []; var seen = {}; var mid = '99999999999999999'; var dt = String(Date.now() + 172800000); var cutz = true;
for (var n = 0; n < 200 && Date.now() < till; n++) {
var r = await Promise.race([R.H.msgs.getLastMessageFrom(conv, mid, dt, 50, false), new Promise(function(res) { setTimeout(function() { res(null); }, 10000); })]);
if (r === null) return n ? JSON.stringify({ okay: true, cutz: true, list: out }) : '{"okay":false}';
var a = Array.isArray(r) ? r : ((r && r.messages) || []); var old = null; var fresh = 0;
for (var i = 0; i < a.length; i++) { var x = a[i]; if (!x || x.msgId === undefined || seen[x.msgId]) continue; seen[x.msgId] = 1; fresh++; var ts = Number(x.sendDttm) || 0; if (ts && (!old || ts < old.ts)) old = { ts: ts, id: String(x.msgId) }; var f = String(x.fromUid); if (ts && ts < since) continue; var me = f === '0'; out.push({ iden: String(x.msgId), usid: me ? '' : f, name: me ? '' : sz(x.dName) || nm(f), text: textOf(x), urlz: urlOf(x), tsms: ts, dire: me ? 'mami_resp' : 'them_resp' }); }
if (!fresh || !old || old.ts < since) { cutz = false; break; }
if (out.length >= maxz) break;
mid = old.id; dt = String(old.ts);
}
return JSON.stringify({ okay: true, cutz: cutz, list: out });
}
