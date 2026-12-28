pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fm-frau-maxm"; pub const verb = "pull"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fm-frau-maxm <pull|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "MaxMind ACCOUNT_ID:LICENSE_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://download.maxmind.com/geoip/databases/GeoLite2-Country/download?suffix=tar.gz", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = ">1" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://geolite.info/geoip/v2.1/country/8.8.8.8", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
