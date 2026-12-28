pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gp-geoc-peli"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gp-geoc-peli <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:4000" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/v1/search?text=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "features|properties.label,geometry.coordinates" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/v1/search?text=london", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
