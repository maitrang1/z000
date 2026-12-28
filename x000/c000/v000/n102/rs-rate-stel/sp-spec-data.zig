pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rs-rate-stel"; pub const verb = "chek"; pub const argn: usize = 0; pub const send = false;
pub const usag = "rs-rate-stel <chek|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set serv";
pub const defs = [_][2][]const u8{ .{ "serv", "" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${serv}.stellate.sh/", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${serv}.stellate.sh/", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
