pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rt-rout-traf"; pub const verb = "rout"; pub const argn: usize = 2; pub const send = false;
pub const usag = "rt-rout-traf <rout|stat> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Trafiklab ResRobot key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.resrobot.se/v2.1/trip?format=json&originId=${n1}&destId=${n2}&accessId=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.resrobot.se/v2.1/location.name?format=json&input=Stockholm&accessId=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
