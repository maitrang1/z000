pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "dd-dyna-dnse"; pub const verb = "sets"; pub const argn: usize = 2; pub const send = true;
pub const usag = "dd-dyna-dnse <sets|stat> <name> <addr> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "DNSExit API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.dnsexit.com/dns/ud/?apikey=${key}&host=${1}&ip=${2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.dnsexit.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
