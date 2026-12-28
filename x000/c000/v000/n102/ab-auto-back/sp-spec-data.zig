pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ab-auto-back"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ab-auto-back <runz|stat> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Back4app REST API key; set appi";
pub const defs = [_][2][]const u8{ .{ "appi", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://parseapi.back4app.com/graphql", .body = "^1", .ctyp = "application/json", .heds = &.{ .{ "X-Parse-Application-Id", "${appi}" }, .{ "X-Parse-REST-API-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://parseapi.back4app.com/graphql", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "X-Parse-Application-Id", "${appi}" }, .{ "X-Parse-REST-API-Key", "${key}" } }, .pick = "" };
