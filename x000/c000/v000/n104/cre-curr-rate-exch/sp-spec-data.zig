pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cre-curr-rate-exch"; pub const verb = "rate"; pub const argn: usize = 2; pub const send = false;
pub const usag = "cre-curr-rate-exch <rate|stat> <base> <goal> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "exchangerate.host access key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.exchangerate.host/convert?access_key=${key}&from=${1}&to=${2}&amount=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "result" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.exchangerate.host/live?access_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
