pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sa-spac-astn"; pub const verb = "open"; pub const argn: usize = 0; pub const send = false;
pub const usag = "sa-spac-astn <open|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Astrometry.net API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://nova.astrometry.net/api/login", .body = "request-json=%7B%22apikey%22%3A%22${key}%22%7D", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "session" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://nova.astrometry.net/api/login", .body = "request-json=%7B%22apikey%22%3A%22${key}%22%7D", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "" };
