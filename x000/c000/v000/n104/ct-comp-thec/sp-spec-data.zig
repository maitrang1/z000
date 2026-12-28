pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ct-comp-thec"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ct-comp-thec <find|stat> <doma> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "The Companies API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.thecompaniesapi.com/v2/companies/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${key}" } }, .pick = "about.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.thecompaniesapi.com/v2/user", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${key}" } }, .pick = "" };
