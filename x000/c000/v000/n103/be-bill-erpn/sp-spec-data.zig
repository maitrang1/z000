pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "be-bill-erpn"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "be-bill-erpn <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "ERPNext API_KEY:API_SECRET; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/resource/Subscription?limit_page_length=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "token ${key}" } }, .pick = "data|name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/method/frappe.auth.get_logged_user", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "token ${key}" } }, .pick = "" };
