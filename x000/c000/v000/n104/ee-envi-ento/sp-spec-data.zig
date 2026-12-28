pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-envi-ento"; pub const verb = "read"; pub const argn: usize = 3; pub const send = false;
pub const usag = "ee-envi-ento <read|stat> <area> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ENTSO-E security token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://web-api.tp.entsoe.eu/api?securityToken=${key}&documentType=A44&in_Domain=${1}&out_Domain=${1}&periodStart=${n2}&periodEnd=${n3}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://web-api.tp.entsoe.eu/api?securityToken=${key}&documentType=A44&in_Domain=10YNL----------L&out_Domain=10YNL----------L&periodStart=202601010000&periodEnd=202601020000", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
