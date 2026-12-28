pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cw-cont-webi"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cw-cont-webi <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Webiny API key; set base to your CloudFront URL";
pub const defs = [_][2][]const u8{ .{ "base", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/cms/read/en-US", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "${base}/cms/read/en-US", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
