const std = @import("std"); const cdpz = @import("cs-cdpz-sock.zig"); const brow = @import("bl-brow-laun.zig"); const page = @import("pe-page-eval.zig"); const cfgz = @import("cl-conf-load.zig"); const jsnz = @import("pj-page-jsnz.zig");
pub const Spot = struct { fond: bool = false, xpos: f64 = 0, ypos: f64 = 0 };
pub const Card = struct { slug: []const u8, name: []const u8, memb: i64, ppdc: i64 };
pub const Ques = struct { kind: []const u8, text: []const u8, opts: []const []const u8 };
pub const Sess = struct { brwz: brow.Brow, conn: *cdpz.Conn,
pub fn open(ctxz: cfgz.Ctxz) !Sess { const gpaz = ctxz.allo; const iozz = ctxz.init.io; const conf = ctxz.conf; try brow.profWait(iozz, ctxz.prof); const exez = (try brow.exezFind(gpaz, iozz, conf.brow_exec_path)) orelse return error.BrowNone; var brwz = try brow.laun(gpaz, iozz, exez, ctxz.prof, conf.brow_head_mode, .{ .widt = conf.brow_wind_widt, .high = conf.brow_wind_high, .scal = conf.brow_wind_scal, .left = conf.brow_wind_left }, conf.brow_time_secs * 1000); errdefer brwz.stop(); const webs = try brow.pageWebs(gpaz, iozz, brwz.port, conf.brow_time_secs * 1000); const conn = try cdpz.connect(std.heap.page_allocator, iozz, brwz.port, webs, 10000); return .{ .brwz = brwz, .conn = conn }; }
pub fn stop(self: *Sess) void { self.conn.close(); self.brwz.stop(); }
pub fn goto(self: *Sess, aren: std.mem.Allocator, url: []const u8) !void { try page.naviPage(aren, self.conn, url, 60000); }
pub fn evalz(self: *Sess, aren: std.mem.Allocator, expr: []const u8) ![]const u8 { return page.evalStrz(aren, self.conn, expr, 0); }
fn callWith(self: *Sess, aren: std.mem.Allocator, func: []const u8, args: anytype) ![]const u8 { const json = try std.json.Stringify.valueAlloc(aren, args, .{}); return self.evalz(aren, try std.fmt.allocPrint(aren, "{s}(...{s})", .{ func, json })); }
fn readJson(comptime Type: type, aren: std.mem.Allocator, text: []const u8) !Type { return std.json.parseFromSliceLeaky(Type, aren, text, .{ .allocate = .alloc_always }) catch error.PageDrif; }
pub fn haltSeen(self: *Sess, aren: std.mem.Allocator, words: []const []const u8, wide: bool) ![]const u8 { return self.callWith(aren, jsnz.HALT, .{ words, wide }); }
pub fn card(self: *Sess, aren: std.mem.Allocator, carz: []const []const u8, deny: []const []const u8, admt: []const []const u8) ![]const Card { return readJson([]const Card, aren, try self.callWith(aren, jsnz.CARD, .{ carz, deny, admt })); }
pub fn find(self: *Sess, aren: std.mem.Allocator, labs: []const []const u8, indl: bool) !Spot { return readJson(Spot, aren, try self.callWith(aren, jsnz.BTNZ, .{ labs, indl })); }
pub fn have(self: *Sess, aren: std.mem.Allocator, labs: []const []const u8) !bool { return std.mem.eql(u8, try self.callWith(aren, jsnz.HAVE, .{labs}), "true"); }
pub fn dlgz(self: *Sess, aren: std.mem.Allocator) ![]const u8 { return self.evalz(aren, jsnz.DLGZ); }
pub fn spot(self: *Sess, aren: std.mem.Allocator, key: []const u8) !Spot { return readJson(Spot, aren, try self.callWith(aren, jsnz.SPOT, .{key})); }
pub fn ques(self: *Sess, aren: std.mem.Allocator) ![]const Ques { return readJson([]const Ques, aren, try self.evalz(aren, jsnz.QUES)); }
pub fn tapz(self: *Sess, aren: std.mem.Allocator, at: Spot) !void { const kinds = [_][]const u8{ "mouseMoved", "mousePressed", "mouseReleased" }; for (kinds) |kind| { const parz = try std.fmt.allocPrint(aren, "{{\"type\":\"{s}\",\"x\":{d},\"y\":{d},\"button\":\"left\",\"clickCount\":1}}", .{ kind, at.xpos, at.ypos }); _ = try self.conn.callJson(aren, "Input.dispatchMouseEvent", parz, 15000); } }
pub fn type_(self: *Sess, aren: std.mem.Allocator, text: []const u8) !void { const parz = try std.json.Stringify.valueAlloc(aren, .{ .text = text }, .{}); _ = try self.conn.callJson(aren, "Input.insertText", parz, 15000); }
pub fn scrl(self: *Sess, aren: std.mem.Allocator) !void { _ = try self.evalz(aren, jsnz.SCRL); }
pub fn prob(self: *Sess, aren: std.mem.Allocator) ![]const u8 { return self.evalz(aren, jsnz.PROB); } };
