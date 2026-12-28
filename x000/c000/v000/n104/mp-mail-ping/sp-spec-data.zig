pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mp-mail-ping"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "mp-mail-ping <send|stat> <addr> <subj> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Pingram API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.pingram.io/send", .body = "{\"type\":\"z000\",\"to\":{\"id\":\"${1}\",\"email\":\"${1}\"},\"email\":{\"subject\":\"${2}\",\"html\":\"${3}\"}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.pingram.io/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
