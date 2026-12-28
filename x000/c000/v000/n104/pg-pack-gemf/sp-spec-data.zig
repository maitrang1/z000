pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pg-pack-gemf"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "pg-pack-gemf <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Gemfury full access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.fury.io/packages?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" }, .{ "Fury-Version", "1" } }, .pick = "|name,kind_key" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.fury.io/packages?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" }, .{ "Fury-Version", "1" } }, .pick = "" };
