const std = @import("std"); const sqli = @import("sw-sqli-wrap.zig");
pub const AIKZ = [_][]const u8{ "prod", "addr", "topi", "mood", "sums", "capt", "ocrz", "tags", "cars_bran", "cars_mode", "desc", "dupe", "safe", "view", "mark" };
const SCHM = [_][:0]const u8{
\\CREATE TABLE sour(name TEXT PRIMARY KEY, adap TEXT NOT NULL, path TEXT NOT NULL, self TEXT NOT NULL DEFAULT '', mark INTEGER NOT NULL DEFAULT 0, onon INTEGER NOT NULL DEFAULT 1);
\\CREATE TABLE hour(sour TEXT NOT NULL, grou TEXT NOT NULL, dayz TEXT NOT NULL, hour INTEGER NOT NULL, mess INTEGER NOT NULL, medi INTEGER NOT NULL, inbo INTEGER NOT NULL, outb INTEGER NOT NULL, PRIMARY KEY(sour,grou,dayz,hour));
\\CREATE TABLE send(sour TEXT NOT NULL, grou TEXT NOT NULL, frmz TEXT NOT NULL, name TEXT NOT NULL, mess INTEGER NOT NULL, PRIMARY KEY(sour,grou,frmz));
\\CREATE TABLE word(sour TEXT NOT NULL, grou TEXT NOT NULL, word TEXT NOT NULL, numm INTEGER NOT NULL, PRIMARY KEY(sour,grou,word));
\\CREATE TABLE link(sour TEXT NOT NULL, grou TEXT NOT NULL, host TEXT NOT NULL, numm INTEGER NOT NULL, PRIMARY KEY(sour,grou,host));
\\CREATE TABLE medi(sour TEXT NOT NULL, grou TEXT NOT NULL, mime TEXT NOT NULL, numm INTEGER NOT NULL, size INTEGER NOT NULL, PRIMARY KEY(sour,grou,mime));
\\CREATE TABLE resp(sour TEXT NOT NULL, grou TEXT NOT NULL, dayz TEXT NOT NULL, numm INTEGER NOT NULL, midd INTEGER NOT NULL, slow INTEGER NOT NULL, PRIMARY KEY(sour,grou,dayz));
\\CREATE TABLE sess(sour TEXT NOT NULL, grou TEXT NOT NULL, dayz TEXT NOT NULL, numm INTEGER NOT NULL, mess INTEGER NOT NULL, mins INTEGER NOT NULL, PRIMARY KEY(sour,grou,dayz));
\\CREATE TABLE phon(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, numz TEXT NOT NULL, PRIMARY KEY(sour,grou,mess,numz));
\\CREATE TABLE pric(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, seqn INTEGER NOT NULL, valu INTEGER NOT NULL, rawz TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess,seqn));
\\CREATE TABLE lang(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, code TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess));
\\CREATE TABLE stop(sour TEXT NOT NULL, word TEXT NOT NULL, numm INTEGER NOT NULL, PRIMARY KEY(sour,word));
\\CREATE TABLE inte(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, tagz TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess));
\\CREATE TABLE spam(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, flag TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess));
\\CREATE TABLE repl(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, stat TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess));
\\CREATE TABLE jobs(iden TEXT PRIMARY KEY, kind TEXT NOT NULL, sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, seqn INTEGER NOT NULL, hint TEXT NOT NULL DEFAULT '', stat TEXT NOT NULL DEFAULT 'wait', tryz INTEGER NOT NULL DEFAULT 0, tsms INTEGER NOT NULL); CREATE INDEX jobs_kind ON jobs(kind, stat);
\\CREATE TABLE note(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, seqn INTEGER NOT NULL, kind TEXT NOT NULL, agre INTEGER NOT NULL, valu TEXT NOT NULL, chek INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess,seqn,kind));
\\CREATE TABLE hash(sour TEXT NOT NULL, frmz TEXT NOT NULL, hash INTEGER NOT NULL, numm INTEGER NOT NULL, tsms INTEGER NOT NULL, PRIMARY KEY(sour,frmz,hash));
\\CREATE TABLE meta(keyz TEXT PRIMARY KEY, valu TEXT NOT NULL);
,
\\CREATE TABLE stat(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, valu TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess));
,
\\ALTER TABLE jobs ADD COLUMN hash INTEGER NOT NULL DEFAULT 0;
\\CREATE TABLE cach(kind TEXT NOT NULL, hash INTEGER NOT NULL, agre INTEGER NOT NULL, valu TEXT NOT NULL, conf INTEGER NOT NULL, tsms INTEGER NOT NULL, PRIMARY KEY(kind,hash));
,
\\UPDATE jobs SET stat='skip' WHERE kind IN ('capt','tags') AND stat='wait';
,
\\UPDATE jobs SET stat='wait', tryz=0 WHERE kind='phot' AND stat='done';
};
pub const Sour = struct { name: []const u8, adap: []const u8, path: []const u8, self: []const u8, mark: i64 };
pub fn open(allo: std.mem.Allocator, path: [:0]const u8) !sqli.Dbzz { var dbzz = try sqli.Dbzz.open(path); errdefer dbzz.clos(); try dbzz.migr(allo, &SCHM); for (AIKZ) |kind| try dbzz.exef(allo, "CREATE TABLE IF NOT EXISTS \"{s}\"(sour TEXT NOT NULL, grou TEXT NOT NULL, mess TEXT NOT NULL, seqn INTEGER NOT NULL, valu TEXT NOT NULL, conf INTEGER NOT NULL, tsms INTEGER NOT NULL, PRIMARY KEY(sour,grou,mess,seqn));", .{kind}); return dbzz; }
pub fn nameOkay(text: []const u8) bool { if (text.len == 0 or text.len > 24) return false; for (text) |byte| { if (!(std.ascii.isAlphanumeric(byte) or byte == '.' or byte == '_' or byte == '-')) return false; } return true; }
pub fn sourList(allo: std.mem.Allocator, dbzz: *sqli.Dbzz, allz: bool) ![]Sour { var list: std.ArrayList(Sour) = .empty; var stmz = try dbzz.prep(if (allz) "SELECT name,adap,path,self,mark FROM sour ORDER BY name;" else "SELECT name,adap,path,self,mark FROM sour WHERE onon=1 ORDER BY name;"); defer stmz.fini(); while (try stmz.step()) try list.append(allo, .{ .name = try allo.dupe(u8, stmz.colzText(0)), .adap = try allo.dupe(u8, stmz.colzText(1)), .path = try allo.dupe(u8, stmz.colzText(2)), .self = try allo.dupe(u8, stmz.colzText(3)), .mark = stmz.colzIntz(4) }); return list.items; }
pub fn sourAddz(dbzz: *sqli.Dbzz, name: []const u8, adap: []const u8, path: []const u8, self: []const u8) !void { if (!nameOkay(name) or (self.len > 0 and !nameOkay(self)) or path.len == 0) return error.SourBadz; if (!std.mem.eql(u8, adap, "zalo")) return error.AdapNone; var stmz = try dbzz.prep("INSERT INTO sour(name,adap,path,self) VALUES(?1,?2,?3,?4) ON CONFLICT(name) DO UPDATE SET adap=excluded.adap, path=excluded.path, self=excluded.self, onon=1;"); defer stmz.fini(); try stmz.bindText(1, name); try stmz.bindText(2, adap); try stmz.bindText(3, path); try stmz.bindText(4, self); _ = try stmz.step(); }
pub fn sourDrop(dbzz: *sqli.Dbzz, name: []const u8) !bool { var stmz = try dbzz.prep("UPDATE sour SET onon=0 WHERE name=?1 AND onon=1;"); defer stmz.fini(); try stmz.bindText(1, name); _ = try stmz.step(); return dbzz.rowz() > 0; }
pub fn metaSetz(dbzz: *sqli.Dbzz, keyz: []const u8, valu: []const u8) !void { var stmz = try dbzz.prep("INSERT INTO meta(keyz,valu) VALUES(?1,?2) ON CONFLICT(keyz) DO UPDATE SET valu=excluded.valu;"); defer stmz.fini(); try stmz.bindText(1, keyz); try stmz.bindText(2, valu); _ = try stmz.step(); }
