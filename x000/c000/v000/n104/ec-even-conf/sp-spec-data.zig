pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ec-even-conf"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ec-even-conf <list|stat> <topc> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://raw.githubusercontent.com/tech-conferences/conference-data/main/conferences/2026/${1}.json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|name,startDate,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.github.com/repos/tech-conferences/conference-data", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
