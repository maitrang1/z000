async function(){
var R = window.__zgrd; if (!R || !R.ok) return '{"err":"noinit"}';
function lim(p, ms, dv) { return Promise.race([p, new Promise(function(res) { setTimeout(function() { res(dv); }, ms); })]); }
var out = { meths: [], arit: -1, nonz: 0, tried: 0, shap: [], erro: '' };
var M = R.H.msgs; var names = {}; var p = M; for (var d = 0; d < 3 && p; d++) { var pn = Object.getOwnPropertyNames(p); for (var q = 0; q < pn.length; q++) names[pn[q]] = 1; p = Object.getPrototypeOf(p); }
out.meths = Object.keys(names).filter(function(n) { return /message|msg/i.test(n); }).filter(function(n) { return /Last|Old|Count|Total/.test(n); }).slice(0, 25); try { out.arit = M.getLastMessageFrom.length; } catch (e) {}
var all = await lim(R.H.grps.getAllGroupInfo(), 8000, []); var arr = Array.isArray(all) ? all : [];
for (var i = 0; i < arr.length && i < 27; i++) { var id = typeof arr[i] === 'string' ? arr[i] : String(arr[i] && arr[i].userId); out.tried++; try { var r = await lim(M.getLastMessageFrom(id, '99999999999999999', String(Date.now() + 172800000), 5, false), 4000, 'timeout'); var a = Array.isArray(r) ? r : ((r && r.messages) || []); if (a.length) { out.nonz++; (out.have = out.have || []).push(id); if (out.shap.length < 2) out.shap.push({ n: a.length, keys: Object.keys(a[0]).slice(0, 25), tp: typeof r }); } else if (out.shap.length < 1 && r && !Array.isArray(r)) out.shap.push({ rk: typeof r === 'object' ? Object.keys(r).slice(0, 10) : String(r).slice(0, 20) }); } catch (e) { out.erro = String(e).slice(0, 150); } }
return JSON.stringify(out);
}
