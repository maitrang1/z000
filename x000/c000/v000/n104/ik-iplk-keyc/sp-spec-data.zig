pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ik-iplk-keyc"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ik-iplk-keyc <find|stat> <addr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set site to your own domain";
pub const defs = [_][2][]const u8{ .{ "site", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://tools.keycdn.com/geo.json?host=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "keycdn-tools:https://${site}" } }, .pick = "data.geo.country_name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://tools.keycdn.com/geo.json?host=8.8.8.8", .body = "", .ctyp = "application/json", .heds = &.{ .{ "user-agent", "keycdn-tools:https://${site}" } }, .pick = "" };
