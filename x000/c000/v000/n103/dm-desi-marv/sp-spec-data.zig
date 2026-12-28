pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dm-desi-marv"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "dm-desi-marv <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Marvel access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.marvelapp.com/graphql", .body = "{\"query\":\"{user{projects{edges{node{name}}}}}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data.user.projects.edges|node.name" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.marvelapp.com/graphql", .body = "{\"query\":\"{user{email}}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
