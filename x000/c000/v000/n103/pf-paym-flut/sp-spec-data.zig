pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pf-paym-flut"; pub const verb = "rate"; pub const argn: usize = 2; pub const send = false;
pub const usag = "pf-paym-flut <rate|stat> <base> <goal> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Flutterwave secret key (test)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.flutterwave.com/v3/transactions/rates?from=${1}&to=${2}&amount=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data.rate" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.flutterwave.com/v3/banks/NG", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
