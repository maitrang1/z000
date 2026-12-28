pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tl-text-linn"; pub const verb = "tran"; pub const argn: usize = 2; pub const send = false;
pub const usag = "tl-text-linn <tran|stat> <text> <lang> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "https://lingva.ml" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/api/v1/auto/${2}/${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "translation" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/api/v1/auto/fr/hello", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
