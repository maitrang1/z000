pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ms-mail-simp"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ms-mail-simp <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SimpleLogin API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://app.simplelogin.io/api/v2/aliases?page_id=0", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Authentication", "${key}" } }, .pick = "aliases|email,enabled" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://app.simplelogin.io/api/user_info", .body = "", .ctyp = "application/json", .heds = &.{ .{ "Authentication", "${key}" } }, .pick = "" };
