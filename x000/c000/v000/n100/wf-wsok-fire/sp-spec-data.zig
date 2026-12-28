pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wf-wsok-fire"; pub const verb = "push"; pub const argn: usize = 2; pub const send = true;
pub const usag = "wf-wsok-fire <push|stat> <path> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Firebase database secret or ID token; set host";
pub const defs = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/${r1}.json?auth=${key}", .body = "{\"text\":\"${2}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/.json?shallow=true&auth=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
