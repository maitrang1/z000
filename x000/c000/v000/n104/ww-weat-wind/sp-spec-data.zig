pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ww-weat-wind"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ww-weat-wind <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Windy testing API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.windy.com/api/point-forecast/v2", .body = "{\"lat\":${n1},\"lon\":${n2},\"model\":\"gfs\",\"parameters\":[\"temp\"],\"levels\":[\"surface\"],\"key\":\"${key}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.windy.com/api/point-forecast/v2", .body = "{\"lat\":49.8,\"lon\":16.8,\"model\":\"gfs\",\"parameters\":[\"temp\"],\"levels\":[\"surface\"],\"key\":\"${key}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
