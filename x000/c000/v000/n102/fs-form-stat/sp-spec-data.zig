pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "fs-form-stat"; pub const verb = "send"; pub const argn: usize = 3; pub const send = true;
pub const usag = "fs-form-stat <send|stat> <name> <mail> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "StaticForms access key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.staticforms.xyz/submit", .body = "{\"apiKey\":\"${key}\",\"name\":\"${1}\",\"email\":\"${2}\",\"message\":\"${3}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.staticforms.xyz/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
