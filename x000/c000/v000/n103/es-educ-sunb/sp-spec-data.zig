pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-educ-sunb"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "es-educ-sunb <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://diksha.gov.in/api/content/v1/search", .body = "{\"request\":{\"filters\":{},\"query\":\"${1}\",\"limit\":5}}", .ctyp = "application/json", .heds = &.{}, .pick = "result.content|name,identifier" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://diksha.gov.in/api/content/v1/search", .body = "{\"request\":{\"filters\":{},\"limit\":1}}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
