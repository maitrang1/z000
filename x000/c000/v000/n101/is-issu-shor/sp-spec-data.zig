pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "is-issu-shor"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "is-issu-shor <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Shortcut API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.app.shortcut.com/api/v3/search/stories?query=${1}&page_size=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Shortcut-Token", "${key}" } }, .pick = "data|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.app.shortcut.com/api/v3/member", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Shortcut-Token", "${key}" } }, .pick = "" };
