pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dh-data-hevo"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "dh-data-hevo <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Hevo ACCESS_KEY:SECRET_KEY; set regn";
pub const defs = [_][2][]const u8{ .{ "regn", "asia" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${regn}.hevodata.com/api/public/v2.0/pipelines", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${regn}.hevodata.com/api/public/v2.0/pipelines", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
