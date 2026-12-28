pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sb-scie-bior"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sb-scie-bior <find|stat> <doiz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.biorxiv.org/details/biorxiv/${r1}/na/json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "collection|title,date" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.biorxiv.org/details/biorxiv/10.1101/339747/na/json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
