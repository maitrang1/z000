pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ff-frau-fing"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ff-frau-fing <read|stat> <evnt> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Fingerprint secret API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.fpjs.io/events/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Auth-API-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.fpjs.io/events/search?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Auth-API-Key", "${key}" } }, .pick = "" };
