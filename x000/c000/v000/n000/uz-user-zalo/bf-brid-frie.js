async function(since){
var R = window.__zgrd; if (!R || !R.ok || !R.H.frnd) return '{"okay":false,"why":"api"}';
var r = await Promise.race([Promise.resolve(R.H.frnd.getListFriendRequest(true, false)), new Promise(function(res) { setTimeout(function() { res(null); }, 15000); })]);
if (!Array.isArray(r)) return JSON.stringify({ okay: false, why: r === null ? 'timeout' : 'shape ' + typeof r });
function sz(v) { return typeof v === 'string' ? v : ''; }
var out = [];
for (var i = 0; i < r.length; i++) { var it = r[i]; var u = it && it.dataInfo; if (!u || u.recommType !== 2 || !u.userId) continue; var ts = Number(u.recommTime || u.friendRequestFetchTime) || 0; if (ts && ts < 100000000000) ts *= 1000; if (ts && ts < since) continue; out.push({ usid: String(u.userId), name: sz(u.displayName) || sz(u.zaloName), text: Array.from(sz(u.recommInfo && u.recommInfo.message)).slice(0, 8000).join(''), tsms: ts }); }
return JSON.stringify({ okay: true, list: out });
}
