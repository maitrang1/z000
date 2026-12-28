pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ct-cryp-theg"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ct-cryp-theg <runz|stat> <json> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "The Graph API key; set sbid to a subgraph id";
pub const defs = [_][2][]const u8{ .{ "sbid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://gateway.thegraph.com/api/subgraphs/id/${sbid}", .body = "^1", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://gateway.thegraph.com/api/subgraphs/id/${sbid}", .body = "{\"query\":\"{_meta{block{number}}}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
