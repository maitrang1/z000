pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ld-lang-data"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ld-lang-data <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Datadog API_KEY:APP_KEY";
pub const defs = [_][2][]const u8{ .{ "site", "datadoghq.com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.${site}/api/v2/llm-obs/v1/projects", .body = "", .ctyp = "application/json", .heds = &.{ .{ "DD-API-KEY", "${usr}" }, .{ "DD-APPLICATION-KEY", "${pwd}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.${site}/api/v1/validate", .body = "", .ctyp = "application/json", .heds = &.{ .{ "DD-API-KEY", "${usr}" } }, .pick = "" };
