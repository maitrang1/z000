pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mm-mock-mocx"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mm-mock-mocx <read|stat> <path> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set host to your mock endpoint";
pub const defs = [_][2][]const u8{ .{ "host", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/${r1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
