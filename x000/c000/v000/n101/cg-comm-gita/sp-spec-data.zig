pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-comm-gita"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cg-comm-gita <list|stat> <repo> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.github.com/repos/${r1}/issues?labels=Gitalk&state=all", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/vnd.github+json" } }, .pick = "|number,title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.github.com/rate_limit", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/vnd.github+json" } }, .pick = "" };
