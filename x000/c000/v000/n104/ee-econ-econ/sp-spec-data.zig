pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-econ-econ"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ee-econ-econ <read|stat> <tick> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Econdb API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.econdb.com/api/series/${1}/?format=json&token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.econdb.com/api/series/CPIUS/?format=json&token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
