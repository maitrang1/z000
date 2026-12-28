pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "aa-airq-airq"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "aa-airq-airq <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AirQo API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.airqo.net/api/v2/devices/measurements?token=${key}&limit=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.airqo.net/api/v2/devices/measurements?token=${key}&limit=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
