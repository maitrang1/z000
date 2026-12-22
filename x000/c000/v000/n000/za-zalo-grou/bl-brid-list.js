async function(){
var R = window.__zgrd; if (!R || !R.ok || !R.H.grps) return '[]';
function lim(p, ms, dv) { return Promise.race([p, new Promise(function(res) { setTimeout(function() { res(dv); }, ms); })]); }
var all = await lim(R.H.grps.getAllGroupInfo(), 8000, []);
var arr = Array.isArray(all) ? all : (all && typeof all === 'object' ? Object.keys(all).map(function(k) { return all[k]; }) : []);
var ids = []; for (var i = 0; i < arr.length; i++) { var a = arr[i]; var gid = typeof a === 'string' ? a : (a && a.userId ? a.userId : ''); if (gid) ids.push(String(gid)); }
var gn = {};
if (ids.length) { try { var gm = await lim(R.H.grps.getGroupsByIds(ids), 6000, {}) || {}; for (var k in gm) { var gi = gm[k]; if (gi && typeof gi === 'object' && typeof gi.displayName === 'string' && gi.displayName) { gn[String(gi.userId || k)] = gi.displayName; gn[String(k)] = gi.displayName; } } } catch (e) {} }
var out = [];
for (var j = 0; j < ids.length; j++) { var id = ids[j]; var nm = gn[id] || ''; if (!nm) { try { nm = String(R.H.names.getDName(id) || ''); } catch (e) {} } out.push({ grou: true, iden: id, mess: 0, name: nm }); }
return JSON.stringify(out);
}
