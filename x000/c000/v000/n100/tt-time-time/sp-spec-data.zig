pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tt-time-time"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "tt-time-time <read|stat> <zone> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "TimeZoneDB key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.timezonedb.com/v2.1/get-time-zone?key=${key}&format=json&by=zone&zone=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "formatted" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.timezonedb.com/v2.1/list-time-zone?key=${key}&format=json&country=VN", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
