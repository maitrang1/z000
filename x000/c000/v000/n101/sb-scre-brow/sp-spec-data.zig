pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sb-scre-brow"; pub const verb = "shot"; pub const argn: usize = 2; pub const send = false;
pub const usag = "sb-scre-brow <shot|stat> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Browserless API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://production-sfo.browserless.io/screenshot?token=${key}", .body = "{\"url\":\"${1}\"}", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://production-sfo.browserless.io/pressure?token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
