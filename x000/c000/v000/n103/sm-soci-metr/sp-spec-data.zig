pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sm-soci-metr"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "sm-soci-metr <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Metricool API token; set usid";
pub const defs = [_][2][]const u8{ .{ "usid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://app.metricool.com/api/admin/simpleProfiles?userId=${usid}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Mc-Auth", "${key}" } }, .pick = "|id,label" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://app.metricool.com/api/admin/simpleProfiles?userId=${usid}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Mc-Auth", "${key}" } }, .pick = "" };
