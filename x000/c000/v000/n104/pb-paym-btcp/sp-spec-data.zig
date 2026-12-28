pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pb-paym-btcp"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "pb-paym-btcp <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "BTCPay API key; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/stores", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "token ${key}" } }, .pick = "|id,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/api-keys/current", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "token ${key}" } }, .pick = "" };
