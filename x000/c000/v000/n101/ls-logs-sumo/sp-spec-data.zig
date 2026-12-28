pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ls-logs-sumo"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ls-logs-sumo <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "HTTP source token (last part of the source URL); set host";
pub const defs = [_][2][]const u8{ .{ "host", "collectors.sumologic.com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/receiver/v1/http/${key}", .body = "^1", .ctyp = "text/plain", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
