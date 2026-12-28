pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wm-wrtc-mete"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "wm-wrtc-mete <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Metered API key; set appn";
pub const defs = [_][2][]const u8{ .{ "appn", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${appn}.metered.live/api/v1/turn/credentials?apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|urls" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${appn}.metered.live/api/v1/turn/credentials?apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
