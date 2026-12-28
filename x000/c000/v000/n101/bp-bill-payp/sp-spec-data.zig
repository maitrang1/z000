pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bp-bill-payp"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bp-bill-payp <read|stat> <subs> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "PayPal sandbox CLIENT_ID:SECRET";
pub const defs = [_][2][]const u8{ .{ "host", "api-m.sandbox.paypal.com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/v1/billing/subscriptions/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/v1/billing/plans?page_size=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://${host}/v1/oauth2/token"; pub const tokb = "grant_type=client_credentials"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = true;
