pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-code-gitv"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cg-code-gitv <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitVerse token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.gitverse.ru/user/repos", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.gitverse.object+json;version=1" } }, .pick = "|full_name,html_url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.gitverse.ru/user/repos", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.gitverse.object+json;version=1" } }, .pick = "" };
