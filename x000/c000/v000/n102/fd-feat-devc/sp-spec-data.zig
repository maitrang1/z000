pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fd-feat-devc"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fd-feat-devc <read|stat> <user> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "DevCycle server SDK key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://bucketing-api.devcycle.com/v1/variables", .body = "{\"user_id\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://bucketing-api.devcycle.com/v1/variables", .body = "{\"user_id\":\"stat\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };
