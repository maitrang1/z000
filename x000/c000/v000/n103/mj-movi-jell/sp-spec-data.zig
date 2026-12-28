pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mj-movi-jell"; pub const verb = "find"; pub const argn: usize = 0; pub const send = false;
pub const usag = "mj-movi-jell <find|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Jellyfin API key";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8096" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/Items?Recursive=true&Limit=20&IncludeItemTypes=Movie,Series", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Emby-Token", "${key}" } }, .pick = "Items|Name,ProductionYear" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/Items?Recursive=true&Limit=20&IncludeItemTypes=Movie,Series", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Emby-Token", "${key}" } }, .pick = "" };
