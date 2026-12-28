pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "np-noti-pubn"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "np-noti-pubn <send|stat> <chan> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "PubNub PUBLISH_KEY:SUBSCRIBE_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://ps.pndsn.com/publish/${usr}/${pwd}/0/${1}/0/%22${2}%22", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://ps.pndsn.com/time/0", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
