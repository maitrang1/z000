pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ux-urls-xgdz"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ux-urls-xgdz <make|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "x.gd API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://xgd.io/V1/shorten?url=${1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://xgd.io/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
