pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wd-webs-deco"; pub const verb = "pull"; pub const argn: usize = 1; pub const send = false;
pub const usag = "wd-webs-deco <pull|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Decodo USER:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://scraper-api.decodo.com/v2/scrape", .body = "{\"url\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "results.0.content" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://scraper-api.decodo.com/v2/scrape", .body = "{\"url\":\"https://example.com\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
