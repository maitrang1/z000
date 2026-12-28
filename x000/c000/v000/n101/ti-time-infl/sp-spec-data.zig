pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ti-time-infl"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ti-time-infl <read|stat> <sqlz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "InfluxDB token; set host and dbnm";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "dbnm", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/query?db=${dbnm}&q=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/query?db=${dbnm}&q=SHOW%20MEASUREMENTS", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
