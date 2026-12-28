pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "an-agen-neon"; pub const verb = "runz"; pub const argn: usize = 1; pub const send = true;
pub const usag = "an-agen-neon <runz|stat> <sqlz> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Neon connection string; set host to the endpoint host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/sql", .body = "{\"query\":\"${1}\",\"params\":[]}", .ctyp = "application/json", .heds = &.{ .{ "Neon-Connection-String", "${key}" } }, .pick = "rows" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${host}/sql", .body = "{\"query\":\"select 1\",\"params\":[]}", .ctyp = "application/json", .heds = &.{ .{ "Neon-Connection-String", "${key}" } }, .pick = "" };
