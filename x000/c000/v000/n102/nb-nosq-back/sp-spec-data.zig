pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "nb-nosq-back"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "nb-nosq-back <push|stat> <clas> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Back4app REST API key; set appi";
pub const defs = [_][2][]const u8{ .{ "appi", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://parseapi.back4app.com/classes/${1}", .body = "^2", .ctyp = "application/json", .heds = &.{ .{ "X-Parse-Application-Id", "${appi}" }, .{ "X-Parse-REST-API-Key", "${key}" } }, .pick = "objectId" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://parseapi.back4app.com/classes/_User?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Parse-Application-Id", "${appi}" }, .{ "X-Parse-REST-API-Key", "${key}" } }, .pick = "" };
