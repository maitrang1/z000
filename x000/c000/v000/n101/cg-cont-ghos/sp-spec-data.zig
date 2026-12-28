pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-cont-ghos"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cg-cont-ghos <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Ghost content API key; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/ghost/api/content/posts/?key=${key}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "posts|title,url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/ghost/api/content/settings/?key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
