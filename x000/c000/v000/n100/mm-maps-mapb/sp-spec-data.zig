pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mm-maps-mapb"; pub const verb = "tile"; pub const argn: usize = 4; pub const send = false;
pub const usag = "mm-maps-mapb <tile|stat> <zoom> <colx> <rowy> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Mapbox access token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.mapbox.com/v4/mapbox.satellite/${n1}/${n2}/${n3}.jpg90?access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">4" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.mapbox.com/search/geocode/v6/forward?q=a&limit=1&access_token=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
