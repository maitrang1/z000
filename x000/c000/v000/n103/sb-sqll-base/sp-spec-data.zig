pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sb-sqll-base"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sb-sqll-base <list|stat> <tabl> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Baserow database token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.baserow.io/api/database/rows/table/${n1}/?user_field_names=true", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "results" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.baserow.io/api/database/tables/all-tables/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
