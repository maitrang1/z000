pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "st-stat-tild"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "st-stat-tild <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Tilda PUBLIC_KEY:SECRET_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.tildacdn.info/v1/getprojectslist/?publickey=${usr}&secretkey=${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "result|id,title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.tildacdn.info/v1/getprojectslist/?publickey=${usr}&secretkey=${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
