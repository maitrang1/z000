pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cx-cust-xcrm"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cx-cust-xcrm <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "X2CRM USER:API_KEY";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8080" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/index.php/api2/Contacts", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "|name,email" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/index.php/api2/Contacts", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
