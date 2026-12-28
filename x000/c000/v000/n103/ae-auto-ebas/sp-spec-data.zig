pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ae-auto-ebas"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ae-auto-ebas <runz|stat> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "8base API token; set wkid";
pub const defs = [_][2][]const u8{ .{ "wkid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.8base.com/${wkid}", .body = "^1", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.8base.com/${wkid}", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
