pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ru-rate-unke"; pub const verb = "chek"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ru-rate-unke <chek|stat> <name> <numb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Unkey root key";
pub const defs = [_][2][]const u8{ .{ "nspc", "asms" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.unkey.com/v2/ratelimit.limit", .body = "{\"namespace\":\"${nspc}\",\"identifier\":\"${1}\",\"limit\":${n2},\"duration\":60000}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.unkey.com/v2/ratelimit.limit", .body = "{\"namespace\":\"${nspc}\",\"identifier\":\"stat\",\"limit\":1000,\"duration\":60000}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
