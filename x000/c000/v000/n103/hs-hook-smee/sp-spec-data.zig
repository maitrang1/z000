pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hs-hook-smee"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "hs-hook-smee <send|stat> <chan> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://smee.io/${1}", .body = "^2", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://smee.io/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
