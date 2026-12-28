pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gp-game-pokn"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gp-game-pokn <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Pokemon TCG API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.pokemontcg.io/v2/cards?q=name:${1}&pageSize=5", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "data|name,set.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.pokemontcg.io/v2/cards?pageSize=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "" };
