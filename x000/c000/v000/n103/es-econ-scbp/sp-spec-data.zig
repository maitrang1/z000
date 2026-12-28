pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-econ-scbp"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "es-econ-scbp <list|stat> <path> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.scb.se/OV0104/v1/doris/en/ssd/${r1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|id,text" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.scb.se/OV0104/v1/doris/en/ssd", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
