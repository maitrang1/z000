pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cf-curr-fran"; pub const verb = "rate"; pub const argn: usize = 2; pub const send = false;
pub const usag = "cf-curr-fran <rate|stat> <base> <goal> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.frankfurter.dev/v1/latest?base=${1}&symbols=${2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "rates" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.frankfurter.dev/v1/latest", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
