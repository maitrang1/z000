pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mg-maps-goon"; pub const verb = "pull"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mg-maps-goon <pull|stat> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Goong map tiles key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://tiles.goong.io/assets/goong_map_web.json?api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">1" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://tiles.goong.io/assets/goong_map_web.json?api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
