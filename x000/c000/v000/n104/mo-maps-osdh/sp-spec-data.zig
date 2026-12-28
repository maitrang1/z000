pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mo-maps-osdh"; pub const verb = "pull"; pub const argn: usize = 4; pub const send = false;
pub const usag = "mo-maps-osdh <pull|stat> <zoom> <colx> <rowy> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OS Data Hub API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.os.uk/maps/raster/v1/zxy/Light_3857/${n1}/${n2}/${n3}.png?key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">4" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.os.uk/maps/raster/v1/zxy/Light_3857/7/63/42.png?key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
