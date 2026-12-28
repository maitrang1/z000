pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "se-stok-edga"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "se-stok-edga <read|stat> <cikn> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "cont", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://data.sec.gov/submissions/CIK${1}.json", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "asms-stok-mark-edga ${cont}" } }, .pick = "name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://data.sec.gov/submissions/CIK0000320193.json", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "asms-stok-mark-edga ${cont}" } }, .pick = "" };
