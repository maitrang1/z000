pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "eh-even-hiev"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "eh-even-hiev <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Hi.Events API token";
pub const defs = [_][2][]const u8{ .{ "host", "api.hi.events" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${host}/events", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/json" } }, .pick = "data|id,title,start_date" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/events", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/json" } }, .pick = "" };
