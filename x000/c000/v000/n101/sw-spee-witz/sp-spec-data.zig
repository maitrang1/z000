pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sw-spee-witz"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sw-spee-witz <read|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Wit.ai server access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.wit.ai/dictation?v=20240304", .body = "@1", .ctyp = "audio/wav", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.wit.ai/apps?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
