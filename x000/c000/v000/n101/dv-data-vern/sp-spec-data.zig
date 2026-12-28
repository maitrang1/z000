pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dv-data-vern"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "dv-data-vern <chek|stat> <mail> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Verifalia USERNAME:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.verifalia.com/v2.6/email-validations?waitTime=30000", .body = "{\"entries\":[{\"inputData\":\"${1}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "entries.data|inputData,classification,status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.verifalia.com/v2.6/credits/balance", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
