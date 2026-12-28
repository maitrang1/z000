pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gi-game-igdb"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gi-game-igdb <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Twitch app CLIENT_ID:SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.igdb.com/v4/games", .body = "search \"${1}\"; fields name,first_release_date; limit 10;", .ctyp = "text/plain", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "Client-ID", "${usr}" } }, .pick = "|id,name" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.igdb.com/v4/games", .body = "search \"${1}\"; fields name,first_release_date; limit 10;", .ctyp = "text/plain", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "Client-ID", "${usr}" } }, .pick = "" };
pub const toku = "https://id.twitch.tv/oauth2/token"; pub const tokb = "grant_type=client_credentials&client_id=${usr}&client_secret=${pwd}"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = false;
