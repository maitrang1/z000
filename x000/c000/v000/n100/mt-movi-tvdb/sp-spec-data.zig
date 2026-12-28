pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mt-movi-tvdb"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mt-movi-tvdb <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "TheTVDB API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api4.thetvdb.com/v4/search?query=${1}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "data|tvdb_id,name,year" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api4.thetvdb.com/v4/search?query=${1}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://api4.thetvdb.com/v4/login"; pub const tokb = "{\"apikey\":\"${key}\"}"; pub const tokc = "application/json"; pub const tokp = "data.token"; pub const tokh = false;
