pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gp-game-pubg"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gp-game-pubg <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "PUBG API key";
pub const defs = [_][2][]const u8{ .{ "shrd", "steam" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.pubg.com/shards/${shrd}/players?filter%5BplayerNames%5D=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.api+json" } }, .pick = "data|id,attributes.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.pubg.com/shards/${shrd}/seasons", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.api+json" } }, .pick = "" };
