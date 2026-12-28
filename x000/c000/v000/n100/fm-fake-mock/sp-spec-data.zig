pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fm-fake-mock"; pub const verb = "make"; pub const argn: usize = 2; pub const send = false;
pub const usag = "fm-fake-mock <make|stat> <schm> <rows> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Mockaroo API key from mockaroo.com";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.mockaroo.com/api/generate.json?schema=${1}&count=${n2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.mockaroo.com/api/types", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "" };
