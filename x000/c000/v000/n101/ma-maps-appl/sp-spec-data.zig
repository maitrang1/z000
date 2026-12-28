pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ma-maps-appl"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ma-maps-appl <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Apple Maps token (JWT) from the Apple developer portal";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
