pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ma-musi-acou"; pub const verb = "find"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ma-musi-acou <find|stat> <secs> <fngr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AcoustID application key; fingerprint from fpcalc";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.acoustid.org/v2/lookup?client=${key}&duration=${n1}&fingerprint=${2}&meta=recordings", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.acoustid.org/v2/lookup?client=${key}&trackid=9ff43b6a-4f16-427c-93c2-92307ca505e0", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
