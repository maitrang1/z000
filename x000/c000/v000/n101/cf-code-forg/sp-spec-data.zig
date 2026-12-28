pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cf-code-forg"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cf-code-forg <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "host", "codeberg.org" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/repos/search?q=${1}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|full_name,html_url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/version", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
