pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-code-chec"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cc-code-chec <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Checkly API key; set acct";
pub const defs = [_][2][]const u8{ .{ "acct", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.checklyhq.com/v1/checks?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "X-Checkly-Account", "${acct}" } }, .pick = "|name,checkType" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.checklyhq.com/v1/checks?limit=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "X-Checkly-Account", "${acct}" } }, .pick = "" };
