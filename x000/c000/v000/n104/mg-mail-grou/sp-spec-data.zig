pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mg-mail-grou"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "mg-mail-grou <send|stat> <addr> <subj> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Groundmail API key; set from";
pub const defs = [_][2][]const u8{ .{ "from", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.groundmail.com/v1/emails", .body = "{\"from\":\"${from}\",\"to\":[\"${1}\"],\"subject\":\"${2}\",\"text\":\"${3}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.groundmail.com/v1/domains", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
