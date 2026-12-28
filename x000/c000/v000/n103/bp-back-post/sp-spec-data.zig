pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bp-back-post"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "bp-back-post <push|stat> <path> <secs> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Posthook API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.posthook.io/v1/hooks", .body = "{\"path\":\"${1}\",\"postIn\":\"${n2}s\",\"data\":{}}", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "data.id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.posthook.io/v1/hooks?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "" };
