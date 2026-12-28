pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mg-maps-geoa"; pub const verb = "tile"; pub const argn: usize = 4; pub const send = false;
pub const usag = "mg-maps-geoa <tile|stat> <zoom> <colx> <rowy> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Geoapify API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://maps.geoapify.com/v1/tile/carto/${n1}/${n2}/${n3}.png?apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">4" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://maps.geoapify.com/v1/tile/carto/0/0/0.png?apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
