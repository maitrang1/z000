pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pw-paym-wise"; pub const verb = "rate"; pub const argn: usize = 2; pub const send = false;
pub const usag = "pw-paym-wise <rate|stat> <base> <goal> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Wise sandbox API token";
pub const defs = [_][2][]const u8{ .{ "host", "api.wise-sandbox.com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/v1/rates?source=${1}&target=${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "0.rate" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/v1/profiles", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
