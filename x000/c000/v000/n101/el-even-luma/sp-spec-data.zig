pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "el-even-luma"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "el-even-luma <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Luma API key (needs paid Luma Plus)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://public-api.luma.com/v1/calendar/list-events", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-luma-api-key", "${key}" } }, .pick = "entries" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://public-api.luma.com/v1/user/get-self", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-luma-api-key", "${key}" } }, .pick = "" };
