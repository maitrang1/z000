pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fd-fake-dice"; pub const verb = "draw"; pub const argn: usize = 2; pub const send = false;
pub const usag = "fd-fake-dice <draw|stat> <seed> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.dicebear.com/9.x/identicon/svg?seed=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">2" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.dicebear.com/9.x/identicon/svg?seed=stat", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
