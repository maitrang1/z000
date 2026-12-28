pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ur-user-rudd"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ur-user-rudd <send|stat> <user> <even> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "RudderStack write key; set host to the data plane";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/v1/track", .body = "{\"userId\":\"${1}\",\"event\":\"${2}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };
