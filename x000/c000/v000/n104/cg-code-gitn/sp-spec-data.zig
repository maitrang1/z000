pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-code-gitn"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cg-code-gitn <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Harness token; set spac";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:3000" }, .{ "spac", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/api/v1/spaces/${spac}/+/repos", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "|path,default_branch" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/api/v1/spaces/${spac}/+/repos", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
