pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tl-trac-laun"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "tl-trac-laun <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set prjc to the client-side ID";
pub const defs = [_][2][]const u8{ .{ "prjc", "" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://otel.observability.app.launchdarkly.com/v1/logs", .body = "{\"resourceLogs\":[{\"resource\":{\"attributes\":[{\"key\":\"highlight.project_id\",\"value\":{\"stringValue\":\"${prjc}\"}}]},\"scopeLogs\":[{\"logRecords\":[{\"body\":{\"stringValue\":\"${1}\"}}]}]}]}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://app.launchdarkly.com/", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
