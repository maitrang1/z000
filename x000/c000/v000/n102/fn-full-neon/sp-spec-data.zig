pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fn-full-neon"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "fn-full-neon <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Neon connection string (use a read-only role); set host, tabl, colz";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "tabl", "" }, .{ "colz", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/sql", .body = "{\"query\":\"select * from ${tabl} where to_tsvector(${colz}) @@ plainto_tsquery($1) limit 10\",\"params\":[\"${1}\"]}", .ctyp = "application/json", .heds = &.{ .{ "Neon-Connection-String", "${key}" } }, .pick = "rows" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${host}/sql", .body = "{\"query\":\"select 1\",\"params\":[]}", .ctyp = "application/json", .heds = &.{ .{ "Neon-Connection-String", "${key}" } }, .pick = "" };
