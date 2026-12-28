pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ma-maps-amap"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ma-maps-amap <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Amap web service key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://restapi.amap.com/v3/geocode/geo?address=${1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "geocodes|formatted_address,location" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://restapi.amap.com/v3/geocode/geo?address=beijing&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
