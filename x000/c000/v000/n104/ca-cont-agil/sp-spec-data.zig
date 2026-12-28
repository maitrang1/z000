pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ca-cont-agil"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ca-cont-agil <list|stat> <type> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Agility fetch API key; set guid";
pub const defs = [_][2][]const u8{ .{ "guid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.aglty.io/${guid}/fetch/en-us/list/${1}?take=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "APIKey", "${key}" } }, .pick = "items|contentID,properties.referenceName" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.aglty.io/${guid}/fetch/en-us/sitemap/flat/website", .body = "", .ctyp = "application/json", .heds = &.{ .{ "APIKey", "${key}" } }, .pick = "" };
