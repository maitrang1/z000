pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "at-auto-trig"; pub const verb = "runz"; pub const argn: usize = 2; pub const send = true;
pub const usag = "at-auto-trig <runz|stat> <task> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Trigger.dev secret key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.trigger.dev/api/v1/tasks/${1}/trigger", .body = "{\"payload\":{\"text\":\"${2}\"}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.trigger.dev/api/v1/runs?page%5Bsize%5D=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
