pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mm-medi-muxz"; pub const verb = "push"; pub const argn: usize = 1; pub const send = true;
pub const usag = "mm-medi-muxz <push|stat> <link> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Mux TOKEN_ID:SECRET from dashboard.mux.com";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.mux.com/video/v1/assets", .body = "{\"inputs\":[{\"url\":\"${1}\"}],\"playback_policies\":[\"public\"]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "data.id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.mux.com/video/v1/assets?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
