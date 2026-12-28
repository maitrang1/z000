pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dp-desi-plac"; pub const verb = "draw"; pub const argn: usize = 3; pub const send = false;
pub const usag = "dp-desi-plac <draw|stat> <widt> <high> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://placehold.co/${n1}x${n2}.png", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">3" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://placehold.co/10x10.png", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
