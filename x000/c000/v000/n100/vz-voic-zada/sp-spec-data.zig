pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vz-voic-zada"; pub const verb = "blnc"; pub const argn: usize = 0; pub const send = false;
pub const usag = "vz-voic-zada <blnc|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Zadarma KEY:SECRET from my.zadarma.com/api";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
