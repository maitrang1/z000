pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "br-bill-recu"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "br-bill-recu <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Recurly private API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://v3.recurly.com/accounts?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" }, .{ "accept", "application/vnd.recurly.v2021-02-25" } }, .pick = "data|code,email" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://v3.recurly.com/accounts?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" }, .{ "accept", "application/vnd.recurly.v2021-02-25" } }, .pick = "" };
