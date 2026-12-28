pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "us-urls-shli"; pub const verb = "make"; pub const argn: usize = 1; pub const send = true;
pub const usag = "us-urls-shli <make|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Shlink API key; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/rest/v3/short-urls", .body = "{\"longUrl\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "shortUrl" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/rest/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "" };
