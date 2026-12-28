pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "am-anim-myan"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "am-anim-myan <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "MyAnimeList client ID";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.myanimelist.net/v2/anime?q=${1}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-MAL-CLIENT-ID", "${key}" } }, .pick = "data|node.id,node.title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.myanimelist.net/v2/anime?q=one&limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-MAL-CLIENT-ID", "${key}" } }, .pick = "" };
