pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "so-scie-opex"; pub const verb = "cnts"; pub const argn: usize = 1; pub const send = false;
pub const usag = "so-scie-opex <cnts|stat> <doiz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.opencitations.net/index/v2/citation-count/doi:${r1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "0.count" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.opencitations.net/index/v2/citation-count/doi:10.1108/jd-12-2013-0166", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
