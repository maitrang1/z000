pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ua-user-asga"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ua-user-asga <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Asgardeo app CLIENT_ID:SECRET; set orgz";
pub const defs = [_][2][]const u8{ .{ "orgz", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.asgardeo.io/t/${orgz}/scim2/Users?count=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "Resources|id,userName" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.asgardeo.io/t/${orgz}/scim2/Users?count=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://api.asgardeo.io/t/${orgz}/oauth2/token"; pub const tokb = "grant_type=client_credentials&scope=internal_user_mgt_list"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
