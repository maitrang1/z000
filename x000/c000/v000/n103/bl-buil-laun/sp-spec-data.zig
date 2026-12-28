pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bl-buil-laun"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bl-buil-laun <list|stat> <ownr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.launchpad.net/1.0/~${1}/ppas", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "entries|name,displayname" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.launchpad.net/1.0/~canonical-kernel-team/ppas", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
