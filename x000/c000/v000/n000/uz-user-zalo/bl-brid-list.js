async function(){
var R = window.__zgrd; if (!R || !R.ok) return '{"okay":false}';
function lim(p, ms) { return Promise.race([p, new Promise(function(res) { setTimeout(function() { res(null); }, ms); })]); }
var cv = await lim(Promise.resolve(R.H.convs.getAllConvSync()), 15000); if (!cv) return '{"okay":false}';
var list = Array.isArray(cv) ? cv : Object.keys(cv).map(function(k) { return cv[k]; });
var out = []; var gids = [];
for (var i = 0; i < list.length; i++) { var c = list[i]; if (!c || !c.userId) continue; var id = String(c.userId); var grou = c.isGroup === true || id.charAt(0) === 'g'; if (grou) gids.push(id); out.push({ iden: id, grou: grou, name: '' }); }
var gn = {};
if (gids.length) { try { var gm = await lim(R.H.grps.getGroupsByIds(gids), 6000) || {}; for (var k in gm) { var gi = gm[k]; if (gi && typeof gi.displayName === 'string' && gi.displayName) { gn[String(gi.userId || k)] = gi.displayName; gn[String(k)] = gi.displayName; } } } catch (e) {} }
for (var j = 0; j < out.length; j++) { var o = out[j]; o.name = gn[o.iden] || ''; if (!o.name) { try { o.name = String(R.H.names.getDName(o.iden) || ''); } catch (e) {} } }
return JSON.stringify({ okay: true, list: out });
}
