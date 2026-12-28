pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ml-mail-loop"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ml-mail-loop <send|stat> <addr> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Loops API key; set tmid";
pub const defs = [_][2][]const u8{ .{ "tmid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://app.loops.so/api/v1/transactional", .body = "{\"transactionalId\":\"${tmid}\",\"email\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://app.loops.so/api/v1/api-key", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
