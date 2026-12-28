pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ca-cust-agil"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ca-cust-agil <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Agile CRM EMAIL:REST_KEY; set site";
pub const defs = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${site}.agilecrm.com/dev/api/contacts?page_size=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "accept", "application/json" } }, .pick = "|id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${site}.agilecrm.com/dev/api/contacts?page_size=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "accept", "application/json" } }, .pick = "" };
