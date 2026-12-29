const std = @import("std"); const cfgz = @import("cl-conf-load.zig");
pub const File = struct { hand: std.Io.File, from: u64, size: u64 };
pub const Body = union(enum) { none, json: []const u8, file: File };
pub const Resp = struct { code: u16, body: []const u8 };
pub const Erro = struct { code: i64 = 0, message: []const u8 = "" };
const Wrap = struct { @"error": ?Erro = null };
fn pump(ctxz: cfgz.Ctxz, sink: *std.Io.Writer, file: File) !void { var buff: [65536]u8 = undefined; var from = file.from; while (from < file.size) { const gotz = try file.hand.readPositionalAll(ctxz.iozz, buff[0..@min(buff.len, file.size - from)], from); if (gotz == 0) return error.FileCutz; try sink.writeAll(buff[0..gotz]); from += gotz; } }
pub fn call(ctxz: cfgz.Ctxz, meth: std.http.Method, urlz: []const u8, auth: []const u8, heds: []const std.http.Header, body: Body) !Resp { var clnt: std.http.Client = .{ .allocator = ctxz.allo, .io = ctxz.iozz }; defer clnt.deinit(); const ctyp: []const u8 = switch (body) { .file => "application/octet-stream", else => "application/json" };
var requ = clnt.request(meth, std.Uri.parse(urlz) catch return error.SendFail, .{ .redirect_behavior = .unhandled, .keep_alive = false, .headers = .{ .authorization = .{ .override = auth }, .content_type = .{ .override = ctyp }, .accept_encoding = .{ .override = "identity" } }, .extra_headers = heds }) catch return error.SendFail; defer requ.deinit();
var buff: [16384]u8 = undefined; switch (body) { .none => requ.sendBodiless() catch return error.SendFail, .json => |text| { requ.transfer_encoding = .{ .content_length = text.len }; var sink = requ.sendBodyUnflushed(&buff) catch return error.SendFail; sink.writer.writeAll(text) catch return error.LostResp; sink.end() catch return error.LostResp; requ.connection.?.flush() catch return error.LostResp; }, .file => |file| { requ.transfer_encoding = .{ .content_length = file.size - file.from }; var sink = requ.sendBodyUnflushed(&buff) catch return error.SendFail; pump(ctxz, &sink.writer, file) catch return error.LostResp; sink.end() catch return error.LostResp; requ.connection.?.flush() catch return error.LostResp; } }
var head: [4096]u8 = undefined; var resp = requ.receiveHead(&head) catch return error.LostResp; var tran: [4096]u8 = undefined; const text = resp.reader(&tran).allocRemaining(ctxz.allo, .limited(1 << 19)) catch return error.LostResp; return .{ .code = @intFromEnum(resp.head.status), .body = text }; }
pub fn parz(comptime Want: type, ctxz: cfgz.Ctxz, body: []const u8) ?Want { return std.json.parseFromSliceLeaky(Want, ctxz.allo, body, .{ .ignore_unknown_fields = true, .allocate = .alloc_always }) catch null; }
pub fn erro(ctxz: cfgz.Ctxz, resp: Resp) Erro { const wrap = parz(Wrap, ctxz, resp.body) orelse return .{}; return wrap.@"error" orelse .{}; }
pub fn good(ctxz: cfgz.Ctxz, resp: Resp) bool { const wrap = parz(Wrap, ctxz, resp.body) orelse return false; return resp.code >= 200 and resp.code < 300 and wrap.@"error" == null; }
pub fn hard(code: i64) bool { return switch (code) { 4, 9, 17, 32, 368, 613, 80001 => true, else => false }; }
pub fn deny(code: i64) bool { return switch (code) { 10, 102, 190, 200 => true, else => false }; }
pub fn whyz(ctxz: cfgz.Ctxz, resp: Resp, tokn: []const u8) []const u8 { const errz = erro(ctxz, resp); const safe = std.mem.replaceOwned(u8, ctxz.allo, errz.message, tokn, "***") catch ""; return std.fmt.allocPrint(ctxz.allo, "http {d} code {d} {s}", .{ resp.code, errz.code, safe[0..@min(safe.len, 200)] }) catch "instagram error"; }
pub fn bear(ctxz: cfgz.Ctxz, tokn: []const u8) ![]const u8 { return std.fmt.allocPrint(ctxz.allo, "OAuth {s}", .{tokn}); }
pub fn digi(text: []const u8) bool { if (text.len == 0 or text.len > 40) return false; for (text) |char| if (!std.ascii.isDigit(char)) return false; return true; }
pub fn edge(ctxz: cfgz.Ctxz, tail: []const u8) ![]const u8 { return std.fmt.allocPrint(ctxz.allo, "{s}/{s}/{s}", .{ ctxz.conf.grap_base_urlz, ctxz.conf.grap_vers_text, tail }); }
