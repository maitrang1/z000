const std = @import("std"); const sqli = @import("sw-sqli-wrap.zig");
const SCHM = [_][:0]const u8{
\\CREATE TABLE meta(keyz TEXT PRIMARY KEY, valu TEXT NOT NULL);
\\CREATE TABLE bund(iden TEXT PRIMARY KEY, grou TEXT NOT NULL, frmz TEXT NOT NULL, howz TEXT NOT NULL, conf INTEGER NOT NULL, warn INTEGER NOT NULL, phot INTEGER NOT NULL, capt INTEGER NOT NULL, bran TEXT NOT NULL, mode TEXT NOT NULL, tsms INTEGER NOT NULL);
\\CREATE TABLE memb(grou TEXT NOT NULL, mess TEXT NOT NULL, bund TEXT NOT NULL, plac TEXT NOT NULL, role TEXT NOT NULL, whyz TEXT NOT NULL, tsms INTEGER NOT NULL, PRIMARY KEY(grou,mess)); CREATE INDEX memb_bund ON memb(bund);
\\CREATE TABLE evid(bund TEXT NOT NULL, kind TEXT NOT NULL, valu TEXT NOT NULL, conf INTEGER NOT NULL, PRIMARY KEY(bund,kind,valu));
,
\\CREATE TABLE pair(grou TEXT NOT NULL, mess TEXT NOT NULL, bund TEXT NOT NULL, okay INTEGER NOT NULL, conf INTEGER NOT NULL, tsms INTEGER NOT NULL, PRIMARY KEY(grou,mess,bund));
};
pub fn open(allo: std.mem.Allocator, path: [:0]const u8) !sqli.Dbzz { var dbzz = try sqli.Dbzz.open(path); errdefer dbzz.clos(); try dbzz.migr(allo, &SCHM); return dbzz; }
pub fn metaSetz(dbzz: *sqli.Dbzz, keyz: []const u8, valu: []const u8) !void { var stmz = try dbzz.prep("INSERT INTO meta(keyz,valu) VALUES(?1,?2) ON CONFLICT(keyz) DO UPDATE SET valu=?2;"); defer stmz.fini(); try stmz.bindText(1, keyz); try stmz.bindText(2, valu); _ = try stmz.step(); }
