pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ep-envi-prot"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ep-envi-prot <read|stat> <ctry> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Protected Planet API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.protectedplanet.net/v3/countries/${1}?token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "country.name,country.pas_count" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.protectedplanet.net/v3/countries/VNM?token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
