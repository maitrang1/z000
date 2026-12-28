pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cf-cont-flyz"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cf-cont-flyz <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Fly.io token from fly tokens create";
pub const defs = [_][2][]const u8{ .{ "orgz", "personal" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.machines.dev/v1/apps?org_slug=${orgz}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "apps|name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.machines.dev/v1/apps?org_slug=${orgz}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
