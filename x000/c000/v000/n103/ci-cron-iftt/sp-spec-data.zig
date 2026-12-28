pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ci-cron-iftt"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ci-cron-iftt <send|stat> <even> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "IFTTT Webhooks key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://maker.ifttt.com/trigger/${1}/with/key/${key}", .body = "{\"value1\":\"${2}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://maker.ifttt.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
