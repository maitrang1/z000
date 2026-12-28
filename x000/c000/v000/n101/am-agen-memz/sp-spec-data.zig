pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "am-agen-memz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "am-agen-memz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Mem0 API key";
pub const defs = [_][2][]const u8{ .{ "user", "asms" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.mem0.ai/v1/memories/search/", .body = "{\"query\":\"${1}\",\"user_id\":\"${user}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.mem0.ai/v1/ping/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
