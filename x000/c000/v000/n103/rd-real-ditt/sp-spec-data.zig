pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rd-real-ditt"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "rd-real-ditt <find|stat> <coll> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Ditto API key; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/api/v4/store/execute", .body = "{\"statement\":\"SELECT * FROM ${r1} LIMIT 10\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "items" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${host}/api/v4/store/execute", .body = "{\"statement\":\"SELECT * FROM stat LIMIT 1\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
