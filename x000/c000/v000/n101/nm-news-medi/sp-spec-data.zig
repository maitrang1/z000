pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "nm-news-medi"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "nm-news-medi <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Mediastack access key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.mediastack.com/v1/news?access_key=${key}&keywords=${1}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|title,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.mediastack.com/v1/sources?access_key=${key}&search=bbc", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
