pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "la-logs-azur"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "la-logs-azur <find|stat> <kqlz> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure access token from az account get-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "wksp", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.loganalytics.azure.com/v1/workspaces/${wksp}/query", .body = "{\"query\":\"${1}\",\"timespan\":\"P1D\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "tables.0.rows" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.loganalytics.azure.com/v1/workspaces/${wksp}/metadata", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
