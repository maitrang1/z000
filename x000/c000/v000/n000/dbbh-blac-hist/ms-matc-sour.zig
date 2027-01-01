const std = @import("std"); const cfgz = @import("cl-conf-load.zig"); const sqli = @import("sw-sqli-wrap.zig"); const logz = @import("ll-logz-line.zig"); const phon = @import("pn-phon-norm.zig");
pub const Cars = struct { iden: []const u8, sell: []const u8, kind: []const u8, phon: std.ArrayList([]const u8) = .empty, vins: std.ArrayList([]const u8) = .empty };
pub const Fing = struct { cars: []const u8, hash: u64 };
pub const Pair = struct { olds: []const u8, newz: []const u8 };
pub const Wait = struct { olds: []const u8, newz: []const u8, sure: i64 };
pub const Deal = struct { iden: []const u8, cars: []const u8, buyr: []const u8, sell: []const u8 };
pub const User = struct { targ: []const u8, text: []const u8 };
pub const Sour = struct { cars: std.StringHashMapUnmanaged(Cars) = .empty, fing: std.ArrayList(Fing) = .empty, link: std.ArrayList(Pair) = .empty, wait: std.ArrayList(Wait) = .empty, deal: std.ArrayList(Deal) = .empty, user: std.ArrayList(User) = .empty };
const SQLC = "SELECT iden,frmz,bran,mode,text FROM cars;";
const SQLP = "SELECT iden,sell,bran,mode,text FROM hist WHERE numb IN (SELECT MAX(numb) FROM hist GROUP BY iden);";
const SQLF = "SELECT iden,hash FROM fing;";
const SQLL = "SELECT olds,newz FROM link l WHERE stat='onon' AND numb=(SELECT MAX(numb) FROM link m WHERE (m.olds=l.olds AND m.newz=l.newz) OR (m.olds=l.newz AND m.newz=l.olds));";
const SQLW = "SELECT olds,newz,sure FROM pair WHERE stat='wait';";
const SQLD = "SELECT iden,cars,buyr,sell FROM hist WHERE numb IN (SELECT MAX(numb) FROM hist GROUP BY iden);";
const SQLE = "SELECT plat,usid,text FROM evnt WHERE dire='them_resp' AND usid<>'';";
const SQLU = "SELECT plat,usid,'' FROM peop WHERE usid<>'';";
fn open(ctxz: cfgz.Ctxz, path: [:0]const u8, name: []const u8) !?sqli.Dbzz { if (!cfgz.here(ctxz, path)) { logz.logz("matc", .warn, "input missing, skipped", name, ""); return null; } return try sqli.Dbzz.read(path); }
fn dupe(ctxz: cfgz.Ctxz, stmz: *sqli.Stmt, indx: c_int) ![]const u8 { return ctxz.allo.dupe(u8, stmz.colzText(indx)); }
fn cars(ctxz: cfgz.Ctxz, sour: *Sour, dbzz: *sqli.Dbzz, sqlz: [:0]const u8) !void { var stmz = try dbzz.prep(sqlz); defer stmz.fini(); while (try stmz.step()) { const slot = try sour.cars.getOrPut(ctxz.allo, stmz.colzText(0)); if (!slot.found_existing) { slot.key_ptr.* = try dupe(ctxz, &stmz, 0); slot.value_ptr.* = .{ .iden = slot.key_ptr.*, .sell = try dupe(ctxz, &stmz, 1), .kind = try std.fmt.allocPrint(ctxz.allo, "{s}\n{s}", .{ stmz.colzText(2), stmz.colzText(3) }) }; } const text = try dupe(ctxz, &stmz, 4); try slot.value_ptr.phon.appendSlice(ctxz.allo, try phon.find(ctxz.allo, text)); try slot.value_ptr.vins.appendSlice(ctxz.allo, try phon.vins(ctxz.allo, text)); } }
fn prod(ctxz: cfgz.Ctxz, sour: *Sour, dbzz: *sqli.Dbzz) !void { try cars(ctxz, sour, dbzz, SQLP); var fing = try dbzz.prep(SQLF); defer fing.fini(); while (try fing.step()) try sour.fing.append(ctxz.allo, .{ .cars = try dupe(ctxz, &fing, 0), .hash = std.fmt.parseInt(u64, fing.colzText(1), 16) catch continue }); var link = try dbzz.prep(SQLL); defer link.fini(); while (try link.step()) try sour.link.append(ctxz.allo, .{ .olds = try dupe(ctxz, &link, 0), .newz = try dupe(ctxz, &link, 1) }); }
fn wait(ctxz: cfgz.Ctxz, sour: *Sour, dbzz: *sqli.Dbzz) !void { var stmz = try dbzz.prep(SQLW); defer stmz.fini(); while (try stmz.step()) try sour.wait.append(ctxz.allo, .{ .olds = try dupe(ctxz, &stmz, 0), .newz = try dupe(ctxz, &stmz, 1), .sure = stmz.colzIntz(2) }); }
fn deal(ctxz: cfgz.Ctxz, sour: *Sour, dbzz: *sqli.Dbzz) !void { var stmz = try dbzz.prep(SQLD); defer stmz.fini(); while (try stmz.step()) try sour.deal.append(ctxz.allo, .{ .iden = try dupe(ctxz, &stmz, 0), .cars = try dupe(ctxz, &stmz, 1), .buyr = try dupe(ctxz, &stmz, 2), .sell = try dupe(ctxz, &stmz, 3) }); }
fn user(ctxz: cfgz.Ctxz, sour: *Sour, dbzz: *sqli.Dbzz) !void { for ([_][:0]const u8{ SQLE, SQLU }) |sqlz| { var stmz = try dbzz.prep(sqlz); defer stmz.fini(); while (try stmz.step()) { const plat = stmz.colzText(0); const usid = stmz.colzText(1); const targ = try std.fmt.allocPrint(ctxz.allo, "{s}:{s}", .{ plat, usid }); if (std.mem.eql(u8, plat, "mail")) _ = std.ascii.lowerString(@constCast(targ), targ); try sour.user.append(ctxz.allo, .{ .targ = targ, .text = try dupe(ctxz, &stmz, 2) }); } } }
pub fn load(ctxz: cfgz.Ctxz) !Sour { var sour: Sour = .{};
if (try open(ctxz, ctxz.cars, "cd-cars-data")) |base| { var dbzz = base; defer dbzz.clos(); try cars(ctxz, &sour, &dbzz, SQLC); }
if (try open(ctxz, ctxz.prod, "dbph-prod-hist")) |base| { var dbzz = base; defer dbzz.clos(); try prod(ctxz, &sour, &dbzz); }
if (try open(ctxz, ctxz.matc, "dbpm-prod-matc")) |base| { var dbzz = base; defer dbzz.clos(); wait(ctxz, &sour, &dbzz) catch |errz| logz.logz("matc", .warn, "input unreadable, skipped", "dbpm-prod-matc", @errorName(errz)); }
if (try open(ctxz, ctxz.deal, "dbdh-deal-hist")) |base| { var dbzz = base; defer dbzz.clos(); try deal(ctxz, &sour, &dbzz); }
if (try open(ctxz, ctxz.upda, "uu-user-upda")) |base| { var dbzz = base; defer dbzz.clos(); try user(ctxz, &sour, &dbzz); }
return sour; }
