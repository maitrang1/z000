pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lf-lowc-flut"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "lf-lowc-flut <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "FlutterFlow API key (paid plan may be needed)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.flutterflow.io/v2/l/listProjects", .body = "{\"project_type\":\"ALL\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.flutterflow.io/v2/l/listProjects", .body = "{\"project_type\":\"ALL\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
