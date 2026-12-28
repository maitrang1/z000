pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sf-spor-foot"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sf-spor-foot <list|stat> <comp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "football-data.org token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.football-data.org/v4/competitions/${1}/matches?status=SCHEDULED", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Auth-Token", "${key}" } }, .pick = "matches|utcDate,homeTeam.name,awayTeam.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.football-data.org/v4/competitions/PL", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Auth-Token", "${key}" } }, .pick = "" };
