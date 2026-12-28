pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "do-docs-outl"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "do-docs-outl <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Outline API key";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:3000" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/api/documents.list", .body = "{\"limit\":10}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data|id,title" };
pub const stat: Call = .{ .meth = .POST, .urlz = "${base}/api/auth.info", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
