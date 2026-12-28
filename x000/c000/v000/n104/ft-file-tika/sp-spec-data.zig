pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ft-file-tika"; pub const verb = "pars"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ft-file-tika <pars|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:9998" } };
pub const call: Call = .{ .meth = .PUT, .urlz = "${base}/tika", .body = "@1", .ctyp = "application/octet-stream", .heds = &.{ .{ "accept", "text/plain" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/version", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "text/plain" } }, .pick = "" };
