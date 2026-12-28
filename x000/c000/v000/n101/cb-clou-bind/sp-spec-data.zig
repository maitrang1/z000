pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cb-clou-bind"; pub const verb = "link"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cb-clou-bind <link|stat> <repo> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://mybinder.org/v2/gh/${r1}/HEAD", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://mybinder.org/health", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
