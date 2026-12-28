pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hm-hook-make"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "hm-hook-make <send|stat> <json> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "webhook id (last part of the hook URL)";
pub const defs = [_][2][]const u8{ .{ "zone", "eu1" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://hook.${zone}.make.com/${key}", .body = "^1", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://status.make.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
