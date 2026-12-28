pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cz-cust-zoho"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cz-cust-zoho <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Zoho CRM access token from api-console.zoho.com";
pub const defs = [_][2][]const u8{ .{ "zone", "com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://www.zohoapis.${zone}/crm/v8/Contacts?fields=Full_Name,Email&per_page=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Zoho-oauthtoken ${key}" } }, .pick = "data|Full_Name,Email" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://www.zohoapis.${zone}/crm/v8/Contacts?fields=Full_Name,Email&per_page=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Zoho-oauthtoken ${key}" } }, .pick = "" };
