pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "et-envi-tref"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "et-envi-tref <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Trefle token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://trefle.io/api/v1/plants/search?q=${1}&token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|common_name,scientific_name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://trefle.io/api/v1/kingdoms?token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
