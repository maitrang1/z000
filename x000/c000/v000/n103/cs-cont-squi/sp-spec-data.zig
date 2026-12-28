pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cs-cont-squi"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cs-cont-squi <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Squidex CLIENT_ID:CLIENT_SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://cloud.squidex.io/api/apps", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "|name,id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://cloud.squidex.io/api/apps", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://cloud.squidex.io/identity-server/connect/token"; pub const tokb = "grant_type=client_credentials&client_id=${usr}&client_secret=${pwd}&scope=squidex-api"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = false;
