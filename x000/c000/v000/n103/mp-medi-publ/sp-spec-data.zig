pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mp-medi-publ"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "mp-medi-publ <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Publitio API_KEY:API_SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
