pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wl-webs-link"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wl-webs-link <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Linkup API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.linkup.so/v1/search", .body = "{\"q\":\"${1}\",\"depth\":\"standard\",\"outputType\":\"searchResults\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "results|name,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.linkup.so/v1/credits/balance", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
