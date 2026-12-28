pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mr-mail-relo"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "mr-mail-relo <send|stat> <addr> <subj> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Reloop API key; set from";
pub const defs = [_][2][]const u8{ .{ "from", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://reloop.sh/api/mail/v1/send", .body = "{\"from\":\"${from}\",\"to\":\"${1}\",\"subject\":\"${2}\",\"text\":\"${3}\"}", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://reloop.sh/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "" };
