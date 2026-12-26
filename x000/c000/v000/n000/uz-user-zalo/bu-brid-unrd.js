async function(){
var out = {}; var have = false; var dbs = await indexedDB.databases();
for (var j = 0; j < dbs.length; j++) { var nm = String(dbs[j].name); if (!/^zdb_\d+$/.test(nm)) continue; var db = await new Promise(function(res) { var q = indexedDB.open(nm); q.onsuccess = function() { res(q.result); }; q.onerror = function() { res(null); }; }); if (!db) continue; if (db.objectStoreNames.contains('unread_conv')) { have = true; var all = await new Promise(function(res) { var q = db.transaction('unread_conv', 'readonly').objectStore('unread_conv').getAll(); q.onsuccess = function() { res(q.result); }; q.onerror = function() { res(null); }; }); if (!all) { db.close(); return 'null'; } all.forEach(function(r) { var n = (Number(r.smsUnreadCount) || 0) + (Number(r.strangerUnreadCount) || 0); if (n > 0) out[String(r.convId)] = n; }); } db.close(); }
return have ? JSON.stringify(out) : 'null';
}
