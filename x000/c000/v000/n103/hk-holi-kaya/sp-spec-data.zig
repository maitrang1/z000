pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hk-holi-kaya"; pub const verb = "list"; pub const argn: usize = 2; pub const send = false;
pub const usag = "hk-holi-kaya <list|stat> <year> <ctry> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://kayaposoft.com/enrico/json/v3.0/getHolidaysForYear/?year=${n1}&country=${2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://kayaposoft.com/enrico/json/v3.0/getSupportedCountries/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
