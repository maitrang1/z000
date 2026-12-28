pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cm-cale-micr"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cm-cale-micr <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Microsoft Graph access token (Graph Explorer; expires hourly)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://graph.microsoft.com/v1.0/me/events?$top=10&$select=subject,start", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "value|start.dateTime,subject" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://graph.microsoft.com/v1.0/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
