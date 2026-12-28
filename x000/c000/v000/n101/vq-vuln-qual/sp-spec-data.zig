pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vq-vuln-qual"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "vq-vuln-qual <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Qualys USER:PASSWORD; set host to your platform";
pub const defs = [_][2][]const u8{ .{ "host", "qualysapi.qualys.com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/2.0/fo/scan/?action=list", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "X-Requested-With", "asvs" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/2.0/fo/scan/?action=list", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "X-Requested-With", "asvs" } }, .pick = "" };
