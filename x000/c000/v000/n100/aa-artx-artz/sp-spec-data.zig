pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "aa-artx-artz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "aa-artx-artz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "agnt", "asma-artx-musm-artz" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.artic.edu/api/v1/artworks/search?q=${1}&fields=id,title,artist_title&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "AIC-User-Agent", "${agnt}" } }, .pick = "data|id,title,artist_title" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.artic.edu/api/v1/artworks?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "AIC-User-Agent", "${agnt}" } }, .pick = "" };
