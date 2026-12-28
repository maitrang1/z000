pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sf-stok-finr"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "sf-stok-finr <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "FINRA CLIENT_ID:SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.finra.org/data/group/otcMarket/name/weeklySummary?limit=5", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "accept", "application/json" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.finra.org/data/group/otcMarket/name/weeklySummary?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" }, .{ "accept", "application/json" } }, .pick = "" };
pub const toku = "https://ews.fip.finra.org/fip/rest/ews/oauth2/access_token?grant_type=client_credentials"; pub const tokb = "grant_type=client_credentials"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
