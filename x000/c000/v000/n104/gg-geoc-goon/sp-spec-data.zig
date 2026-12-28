pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gg-geoc-goon"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gg-geoc-goon <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Goong API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://rsapi.goong.io/geocode?address=${1}&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|formatted_address,geometry.location.lat,geometry.location.lng" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://rsapi.goong.io/geocode?address=hanoi&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
