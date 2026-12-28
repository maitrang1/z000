pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rn-rout-nsnl"; pub const verb = "rout"; pub const argn: usize = 2; pub const send = false;
pub const usag = "rn-rout-nsnl <rout|stat> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "NS API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://gateway.apiportal.ns.nl/reisinformatie-api/api/v3/trips?fromStation=${1}&toStation=${2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://gateway.apiportal.ns.nl/reisinformatie-api/api/v2/stations?q=utr", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Ocp-Apim-Subscription-Key", "${key}" } }, .pick = "" };
