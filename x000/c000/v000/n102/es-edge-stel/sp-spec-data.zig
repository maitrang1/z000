pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-edge-stel"; pub const verb = "purg"; pub const argn: usize = 0; pub const send = true;
pub const usag = "es-edge-stel <purg|stat> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Stellate purge token; set serv";
pub const defs = [_][2][]const u8{ .{ "serv", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://admin.stellate.co/${serv}", .body = "{\"query\":\"mutation{_purgeAll}\"}", .ctyp = "application/json", .heds = &.{ .{ "stellate-token", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://admin.stellate.co/${serv}", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "stellate-token", "${key}" } }, .pick = "" };
