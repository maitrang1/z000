pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ge-game-epic"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ge-game-epic <chek|stat> <user> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "EOS CLIENT_ID:SECRET; set dply";
pub const defs = [_][2][]const u8{ .{ "dply", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.epicgames.dev/sanctions/v1/productUser/${1}/active", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.epicgames.dev/sanctions/v1/productUser/stat/active", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://api.epicgames.dev/auth/v1/oauth/token"; pub const tokb = "grant_type=client_credentials&deployment_id=${dply}"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
