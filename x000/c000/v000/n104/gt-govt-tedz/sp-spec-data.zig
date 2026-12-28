pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gt-govt-tedz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gt-govt-tedz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.ted.europa.eu/v3/notices/search", .body = "{\"query\":\"FT~\\\"${1}\\\"\",\"fields\":[\"publication-number\",\"notice-title\"],\"limit\":5}", .ctyp = "application/json", .heds = &.{}, .pick = "notices|publication-number" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.ted.europa.eu/v3/notices/search", .body = "{\"query\":\"publication-date>20260101\",\"fields\":[\"publication-number\"],\"limit\":1}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
