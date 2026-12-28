pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hi-holi-ital"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "hi-holi-ital <list|stat> <year> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://date.nager.at/api/v3/PublicHolidays/${n1}/IT", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|date,localName" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://date.nager.at/api/v3/PublicHolidays/2026/IT", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
