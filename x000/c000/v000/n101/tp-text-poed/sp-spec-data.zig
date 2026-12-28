pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tp-text-poed"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "tp-text-poed <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "POEditor read-only API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.poeditor.com/v2/projects/list", .body = "api_token=${key}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "result.projects|id,name" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.poeditor.com/v2/projects/list", .body = "api_token=${key}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "result" };
