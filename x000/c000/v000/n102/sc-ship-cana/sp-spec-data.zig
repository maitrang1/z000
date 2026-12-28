pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sc-ship-cana"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sc-ship-cana <trac|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Canada Post dev USERNAME:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "host", "ct.soa-gw.canadapost.ca" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/vis/track/pin/${1}/summary", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "accept", "application/vnd.cpc.track-v2+xml" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/vis/track/pin/1371134583769923/summary", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "accept", "application/vnd.cpc.track-v2+xml" } }, .pick = "" };
