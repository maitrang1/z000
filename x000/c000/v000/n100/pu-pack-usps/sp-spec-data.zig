pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pu-pack-usps"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pu-pack-usps <trac|stat> <numb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "USPS app CONSUMER_KEY:SECRET from developers.usps.com";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://apis.usps.com/tracking/v3/tracking/${1}?expand=SUMMARY", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://apis.usps.com/tracking/v3/tracking/${1}?expand=SUMMARY", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://apis.usps.com/oauth2/v3/token"; pub const tokb = "grant_type=client_credentials&client_id=${usr}&client_secret=${pwd}"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = false;
