pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ta-trac-apps"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ta-trac-apps <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "AppSignal personal API token; set apid";
pub const defs = [_][2][]const u8{ .{ "apid", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://appsignal.com/api/${apid}/markers.json?token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://appsignal.com/api/${apid}/markers.json?token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
