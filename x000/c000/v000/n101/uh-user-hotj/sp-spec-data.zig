pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "uh-user-hotj"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "uh-user-hotj <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Hotjar CLIENT_ID:SECRET; set site";
pub const defs = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.hotjar.io/v1/sites/${site}/surveys", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "results|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.hotjar.io/v1/sites/${site}/surveys?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://api.hotjar.io/v1/oauth/token"; pub const tokb = "grant_type=client_credentials&client_id=${usr}&client_secret=${pwd}"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = false;
