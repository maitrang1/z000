pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fk-form-kwes"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "fk-form-kwes <send|stat> <name> <mail> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Kwes form id";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://kwesforms.com/api/f/${key}", .body = "{\"name\":\"${1}\",\"email\":\"${2}\",\"message\":\"${3}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://kwesforms.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
