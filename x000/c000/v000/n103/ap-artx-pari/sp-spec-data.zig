pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ap-artx-pari"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ap-artx-pari <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Paris Musees API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://apicollections.parismusees.paris.fr/graphql", .body = "{\"query\":\"{nodeQuery(limit:10){entities{entityLabel}}}\"}", .ctyp = "application/json", .heds = &.{ .{ "auth-token", "${key}" } }, .pick = "data.nodeQuery.entities|entityLabel" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://apicollections.parismusees.paris.fr/graphql", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "auth-token", "${key}" } }, .pick = "" };
