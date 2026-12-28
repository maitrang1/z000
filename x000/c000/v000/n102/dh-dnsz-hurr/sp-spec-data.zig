pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dh-dnsz-hurr"; pub const verb = "sets"; pub const argn: usize = 2; pub const send = true;
pub const usag = "dh-dnsz-hurr <sets|stat> <name> <addr> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Hurricane Electric per-record DDNS key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://dyn.dns.he.net/nic/update?hostname=${1}&password=${key}&myip=${2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://dns.he.net/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
