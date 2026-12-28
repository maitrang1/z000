pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "st-subd-thed"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "st-subd-thed <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "serv", "1.1.1.1" } };
pub const fqdn = "${1}.is-a.good.dev";
