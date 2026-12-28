pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fz-form-zoho"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "fz-form-zoho <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Zoho Forms access token";
pub const defs = [_][2][]const u8{ .{ "zone", "com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://forms.zoho.${zone}/api/forms", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Zoho-oauthtoken ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://forms.zoho.${zone}/api/forms", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Zoho-oauthtoken ${key}" } }, .pick = "" };
