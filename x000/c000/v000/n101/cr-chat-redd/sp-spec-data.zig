pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cr-chat-redd"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cr-chat-redd <list|stat> <subz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Reddit app CLIENT_ID:SECRET from reddit.com/prefs/apps";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://oauth.reddit.com/r/${1}/new?limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "data.children|data.title,data.permalink" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oauth.reddit.com/r/redditdev/new?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://www.reddit.com/api/v1/access_token"; pub const tokb = "grant_type=client_credentials"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
