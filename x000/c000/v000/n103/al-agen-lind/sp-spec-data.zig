pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "al-agen-lind"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "al-agen-lind <send|stat> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Lindy webhook secret; set hook";
pub const defs = [_][2][]const u8{ .{ "hook", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://public.lindy.ai/api/v1/webhooks/lindy/${hook}", .body = "^1", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://public.lindy.ai/api/v1/webhooks/lindy/${hook}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
