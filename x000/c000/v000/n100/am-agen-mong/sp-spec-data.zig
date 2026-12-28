pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "am-agen-mong"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "am-agen-mong <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Atlas service account as CLIENT_ID:SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://cloud.mongodb.com/api/atlas/v2/clusters", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "accept", "application/vnd.atlas.2024-08-05+json" } }, .pick = "results" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cloud.mongodb.com/api/atlas/v2/clusters", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "accept", "application/vnd.atlas.2024-08-05+json" } }, .pick = "" };
pub const toku = "https://cloud.mongodb.com/api/oauth/token"; pub const tokb = "grant_type=client_credentials"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
