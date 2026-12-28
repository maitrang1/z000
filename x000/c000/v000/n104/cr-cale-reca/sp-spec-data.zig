pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cr-cale-reca"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cr-cale-reca <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Recall.ai API key";
pub const defs = [_][2][]const u8{ .{ "regn", "us-west-2" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${regn}.recall.ai/api/v2/calendars/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "results|id,platform,status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${regn}.recall.ai/api/v2/calendars/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };
