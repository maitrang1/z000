pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tl-text-libr"; pub const verb = "tran"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tl-text-libr <tran|stat> <text> <lang> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:5000" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/translate", .body = "{\"q\":\"${1}\",\"source\":\"auto\",\"target\":\"${2}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "translatedText" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/languages", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
