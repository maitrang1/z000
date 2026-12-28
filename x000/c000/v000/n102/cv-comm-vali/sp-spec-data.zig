pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cv-comm-vali"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cv-comm-vali <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "LeanCloud APP_ID:APP_KEY; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/1.1/classes/Comment?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-LC-Id", "${usr}" }, .{ "X-LC-Key", "${pwd}" } }, .pick = "results|nick,comment" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/1.1/classes/Comment?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-LC-Id", "${usr}" }, .{ "X-LC-Key", "${pwd}" } }, .pick = "" };
